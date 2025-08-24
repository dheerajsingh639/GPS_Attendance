import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/data/repository/location_tracker.dart';
import 'package:biometrics/screen/admin/admin_notification/data/repository/admin_notification_api.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/db_model/employee_db_function_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/get_me_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/repository/db_functions/employee_db_functions.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/repository/employee_home_screen_api.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:meta/meta.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'profile_photo_event.dart';

part 'profile_photo_state.dart';

class ProfilePhotoBloc extends Bloc<ProfilePhotoEvent, ProfilePhotoState> {
  ProfilePhotoBloc() : super(ProfilePhotoInitial()) {
    on<FetchProfilePhoto>(_onFetchProfilePhoto);
    print('object');

    on<UploadProfilePhoto>(_onUploadProfilePhoto);
    on<SendLocationWithTimerPauseEvent>(_onPauseTracking);
    on<SendLocationWithTimerResumeEvent>(_onResumeTracking);
    on<SendLocationWithTimerEvent>(_onSendLocationTimer);
    on<SendLocationWithTimerSubEvent>(_onStartLocationTracking);
    on<StopLocationWithTimerEvent>(_onStopLocationTracking);
    unawaited(Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.medium,
      forceAndroidLocationManager: true,
      timeLimit: const Duration(seconds: 10),
    ).then((freshPosition) async {
      print("Location fetched for caching");
    }));
  }

  // Future<void> _onFetchProfilePhoto(
  //     FetchProfilePhoto event, Emitter<ProfilePhotoState> emit) async {
  //   emit(ProfilePhotoLoading());
  //
  //   try {
  //     await initializeFirebaseMessaging();
  //     await _requestNotificationPermission();
  //
  //     final token = await FirebaseMessaging.instance.getToken();
  //     firebasetoken = token;
  //
  //     final isTokenSent = AppConstants.isNotificationSended == true ||
  //         await AdminNotificationApi.sendFirebaseToken(token ?? "");
  //
  //     if (!isTokenSent) throw Exception("Firebase token not sent");
  //
  //     final result = await EmployeeHomeScreenApi.getProfilePhoto(token ?? "");
  //     print("result print ${jsonEncode(result)}");
  //
  //     await _handleProfileResponse(result, emit);
  //   } on DioException catch (e) {
  //     // await _handleProfileResponse(result, emit);
  //     // Handle Dio-specific errors silently or log
  //     emit(ProfilePhotoError('Failed to load profile photo'));
  //
  //     print('Dio error: ${e.message}');
  //   } catch (e) {
  //     emit(ProfilePhotoError('Failed to load profile photo'));
  //   }
  // }

  Future<void> _onFetchProfilePhoto(
    FetchProfilePhoto event,
    Emitter<ProfilePhotoState> emit,
  ) async {
    emit(ProfilePhotoLoading());

    try {
      await initializeFirebaseMessaging();
      await _requestNotificationPermission();

      final token = await FirebaseMessaging.instance.getToken();
      firebasetoken = token;

      final isTokenSent = AppConstants.isNotificationSended == true ||
          await AdminNotificationApi.sendFirebaseToken(token ?? "");

      if (!isTokenSent) throw Exception("Firebase token not sent");

      final result = await EmployeeHomeScreenApi.getProfilePhoto(token ?? "");

      final modifiedResult = Map<String, dynamic>.from(result);

      final prefs = await SharedPreferences.getInstance();
      Map<String, dynamic> selectedTimes = result;
      String encodedMap = json.encode(selectedTimes);
      prefs.setString('timeData', encodedMap);
      print('object22');

      prefs.setBool('isserverlive', true);

      String? encodedMap1 = prefs.getString('timeData');
      Map<String, dynamic> decodedMap = json.decode(encodedMap);
      print("profile_photo_bloc.dart ${decodedMap['AttendanceMode']}");

      await _handleProfileResponse(decodedMap, emit);
    } on DioException catch (e) {
      final prefs = await SharedPreferences.getInstance();
      prefs.setBool('isserverlive', false);
      String? encodedMap1 = prefs.getString('timeData');
      Map<String, dynamic> decodedMap = json.decode(encodedMap1 ?? "");

      if (decodedMap != null) {
        await _handleProfileResponse(decodedMap, emit);
      } else {
        emit(ProfilePhotoError('Failed to load profile photo..}'));
      }
      //emit(ProfilePhotoError('Failed to load profile photo'));
      print('Dio error: ${e.message}');
    } catch (e) {
      final prefs = await SharedPreferences.getInstance();
      prefs.setBool('isserverlive', false);
      String? encodedMap1 = prefs.getString('timeData');
      Map<String, dynamic> decodedMap =
          json.decode(prefs.getString('timeData').toString());
      if (decodedMap != null) {
        await _handleProfileResponse(decodedMap, emit);
      } else {
        emit(ProfilePhotoError('Failed to load profile photo..}'));
      }
    }
  }

  Future<void> _onUploadProfilePhoto(
      UploadProfilePhoto event, Emitter<ProfilePhotoState> emit) async {
    emit(ProfilePhotoUploading());

    try {
      final result = await EmployeeHomeScreenApi.UploadBase64Photo(event.photo);
      result == 'Success'
          ? add(FetchProfilePhoto())
          : emit(ProfilePhotoError('Failed to upload profile photo'));
    } catch (e, stacktrace) {
      debugPrint('Upload error: $e\n$stacktrace');
      emit(ProfilePhotoError('Failed to upload profile photo'));
    }
  }

  Future<void> _onPauseTracking(SendLocationWithTimerPauseEvent event,
      Emitter<ProfilePhotoState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('paused_time', DateTime.now().millisecondsSinceEpoch);
    stopTracking();
    if (minutes != 0) isTracking = true;
  }

  Future<void> _onResumeTracking(SendLocationWithTimerResumeEvent event,
      Emitter<ProfilePhotoState> emit) async {
    if (isTracking) checkResume();
  }

  Future<void> _onSendLocationTimer(
      SendLocationWithTimerEvent event, Emitter<ProfilePhotoState> emit) async {
    if (minutes <= 0) {
      add(StopLocationWithTimerEvent());
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    if (startTime != null && endTime != null) {
      prefs.setInt(
          "startTimeMinutes", startTime!.hour * 60 + startTime!.minute);
      prefs.setInt("endTimeMinutes", endTime!.hour * 60 + endTime!.minute);
    }

    final prev = prefs.getInt("minutes");
    prefs.setInt("minutes", minutes);
    print("hello $minutes");

    if (prev != minutes && minutes != 0) {
      add(StopLocationWithTimerEvent());
      add(SendLocationWithTimerSubEvent());
    }
    if (minutes >= 0) {
      add(SendLocationWithTimerSubEvent());
    } else {
      add(StopLocationWithTimerEvent());
    }
  }

  Future<void> _onStartLocationTracking(SendLocationWithTimerSubEvent event,
      Emitter<ProfilePhotoState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("isGPSTrackingLive", true);
    if (await permissionHandler() && minutes > 0) {
      if (timer == null || !(timer?.isActive ?? false)) {
        startBgTask(); // Only start if timer isn't already running
      }
    }
  }

  Future<void> _onStopLocationTracking(
      StopLocationWithTimerEvent event, Emitter<ProfilePhotoState> emit) async {
    isChecked = isLoaded = isTracking = false;
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("isGPSTrackingLive", false);
    prefs.setInt("minutes", 0);

    if (Platform.isAndroid) {
      await platform.invokeMethod('stopService');
    } else {
      if (timer?.isActive ?? false) {
        timer?.cancel();
        timer = null;
      }

      notification.cancel(0);
    }
  }

  Future<void> _requestNotificationPermission() async {
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    FirebaseMessaging.instance.setAutoInitEnabled(true);
  }

  Future<void> _handleProfileResponse(
      Map<String, dynamic> result, Emitter<ProfilePhotoState> emit) async {
    final shared = await SharedPreferences.getInstance();
    shared.setBool("Checked", true);
    await AppConstants.getEmployeeSharedPreferences();

    if (result["ValidUser"] == "0") {
      await AppConstants.setEmployeeSharedPreferencesLogout();
      add(StopLocationWithTimerEvent());
      emit(EmployeeLogoutState());
      return;
    }

    final photo = result["User_Photo_Base64"];

    // Save full profile JSON
    final jsonString = jsonEncode(result);
    await shared.setString("profile_photo_block", jsonString);

    final savedProfileJson = shared.getString("profile_photo_block");
    if (savedProfileJson == null) {
      print("profile_photo_block not found");
      return;
    }

    final profileMap = jsonDecode(savedProfileJson);
    final profileData = EmployeePhotoResponse.fromJson(profileMap);

    _setTrackingTimeData(result);

    if (profileData.attendanceMode != null) {
      shared.setString("AttendanceMode", profileData.attendanceMode!);
    }

    try {
      profile = photo; // make sure `profile` is declared properly
      emit(ProfilePhotoLoaded(profileData));

      if (!isLoaded) {
        isLoaded = true;

        final start = result["TrackingStartTime"];
        final end = result["TrackingEndTime"];

        // You can conditionally trigger location logic here if needed
        add(SendLocationWithTimerEvent());
      }
    } catch (e) {
      print("Profile processing error: $e");
    }
  }

  // Future<void> _handleProfileResponse(
  //   Map<String, dynamic> result,
  //   Emitter<ProfilePhotoState> emit,
  // ) async {
  //   final shared = await SharedPreferences.getInstance();
  //   shared.setBool("Checked", true);
  //   await AppConstants.getEmployeeSharedPreferences();
  //
  //   if (result["ValidUser"] == "0") {
  //     await AppConstants.setEmployeeSharedPreferencesLogout();
  //     add(StopLocationWithTimerEvent());
  //     emit(EmployeeLogoutState());
  //     return;
  //   }
  //
  //   if (result["AttendanceMode"] != null) {
  //     shared.setString("AttendanceMode", result["AttendanceMode"]);
  //   }
  //
  //   // Save entire result to SharedPreferences
  //   final jsonString = jsonEncode(result);
  //   await shared.setString("profile_photo_block", jsonString);
  //
  //   // Read the saved data
  //   final savedProfileJson = shared.getString("profile_photo_block");
  //   if (savedProfileJson == null) {
  //     print(" profile_photo_block not found");
  //     return;
  //   }
  //
  //   final Map<String, dynamic> profileMap = jsonDecode(savedProfileJson);
  //   final profileData = EmployeePhotoResponse.fromJson(profileMap);
  //
  //   // Set global profile image
  //   profile = profileMap["User_Photo_Base64"];
  //
  //   emit(ProfilePhotoLoaded(profileData));
  //
  //   if (!isLoaded) {
  //     isLoaded = true;
  //     add(SendLocationWithTimerEvent());
  //   }
  //
  //   _setTrackingTimeData(profileMap);
  //
  //   // Optional: Log cleaned JSON
  //   final logData = Map<String, dynamic>.from(profileMap);
  //   if (logData["User_Photo_Base64"]!.toString().length > 30) {
  //     logData["User_Photo_Base64"] =
  //         "${logData["User_Photo_Base64"].toString().substring(0, 30)}...";
  //   }
  //
  //   final formattedJson = const JsonEncoder.withIndent('  ').convert(logData);
  //   print(" Profile JSON:\n$formattedJson");
  // }

  void _setTrackingTimeData(Map<String, dynamic> result) async {
    try {

      minutes = int.parse(result["minuts"]);
      final prefs = await SharedPreferences.getInstance();
      prefs.setBool("isGPSTrackingLive", minutes > 0);
      if (minutes < 1) {
        add(StopLocationWithTimerEvent());
        notification.cancel(0);
      }
      startTime = _parseTimeOfDay(result["TrackingStartTime"] ?? "");
      endTime = _parseTimeOfDay(result["TrackingEndTime"] ?? "");
      if (startTime != null && endTime != null) {
        prefs.setInt(
            "startTimeMinutes", startTime!.hour * 60 + startTime!.minute);
        prefs.setInt("endTimeMinutes", endTime!.hour * 60 + endTime!.minute);
      } else {
        add(StopLocationWithTimerEvent());
      }
    } catch (e) {
      minutes = 0;
      final prefs = await SharedPreferences.getInstance();
      prefs.setBool("isGPSTrackingLive", false);
      add(StopLocationWithTimerEvent());
    }
  }

  Future<bool> initializeFirebaseMessaging() async {
    NotificationSettings settings =
        await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    await _initializeLocalNotifications();

    return false;
  }

  Future<void> _initializeLocalNotifications() async {
    const initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const initializationSettingsIOS = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await notification.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) {
        // Handle notification tap
      },
    );

    await notification
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  bool _isWithinWorkingHours(TimeOfDay start, TimeOfDay end) {
    final now = TimeOfDay.fromDateTime(DateTime.now());
    final nowMinutes = now.hour * 60 + now.minute;
    final startMinutes = start.hour * 60 + start.minute;
    final endMinutes = end.hour * 60 + end.minute;

    return nowMinutes >= startMinutes && nowMinutes < endMinutes;
  }

  int minutes = -1;
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  bool isChecked = false;
  String profile = "";
  bool isLoaded = false;
  Timer? timer;
  String? firebasetoken;
  bool isTracking = false;

  // notification variables
  final FlutterLocalNotificationsPlugin notification =
      FlutterLocalNotificationsPlugin();
  static AndroidNotificationChannel channel = const AndroidNotificationChannel(
    'Channel_id',
    'Channel_title',
    description: 'This channel is used for important notifications.',
    importance: Importance.high,
    playSound: true,
  );

  InitializationSettings initializationSettings = const InitializationSettings(
    android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    iOS: DarwinInitializationSettings(),
  );

  void onAppOpened() {
    if (startTime != null && endTime != null) {
      final now = TimeOfDay.fromDateTime(DateTime.now());
      // if (_isWithinWorkingHours(startTime!, endTime!)) {
      startBgTask(); // Tracking starts only when app is open and within working hours
      // }
    }
  }

  final MethodChannel platform =
      const MethodChannel('com.RealtimeBiometrics.realtime/location_service');

  Future<void> startBgTask() async {
    if (Platform.isAndroid) {
      await platform.invokeMethod('startService', {'interval': minutes});
    } else {
      notification.initialize(initializationSettings);

      timer = Timer.periodic(
        Duration(minutes: minutes),
        (timer) async {
          print(
              "Timer run at : ${DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now())}");
          if (startTime != null && endTime != null) {
            if (!_isWithinWorkingHours(startTime!, endTime!)) {
              bool isAlreadyPresent = false;
              if (Platform.isAndroid) {
                final int notificationId = 0;
                final String notificationTitle = "Location Tracking...";
                final String notificationBody = "Outside of Working Hours";

                // Check active notifications (Android only)
                final List<ActiveNotification>? activeNotifications =
                    await notification
                        .resolvePlatformSpecificImplementation<
                            AndroidFlutterLocalNotificationsPlugin>()
                        ?.getActiveNotifications();

                isAlreadyPresent = activeNotifications?.any((n) =>
                        n.id == notificationId &&
                        n.title == notificationTitle &&
                        n.body == notificationBody) ??
                    false;
              } else {
                final prefs = await SharedPreferences.getInstance();
                final lastBody = prefs.getString('last_notification_body');

                if (lastBody != "Outside of Working Hours") {
                  isAlreadyPresent = false;
                  await prefs.setString(
                      'last_notification_body', "Outside of Working Hours");
                }
              }

              if (!isAlreadyPresent) {
                notification.show(
                  0,
                  "Location Tracking...",
                  "Outside of Working Hours",
                  NotificationDetails(
                    android: AndroidNotificationDetails(
                      channel.id,
                      channel.name,
                      icon: '@mipmap/ic_launcher',
                    ),
                    iOS: const DarwinNotificationDetails(
                      presentSound: true,
                      presentAlert: true,
                      presentBadge: true,
                    ),
                  ),
                );
              }
              return;
            }
          }
          unawaited(bgOnIos());
        },
      );
    }
  }

  /// Check if the app was paused and calculate elapsed time
  Future<void> checkResume() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // int? pausedTime = prefs.getInt('paused_time');

    // if (pausedTime != null) {
    //   int elapsedTime = DateTime.now().millisecondsSinceEpoch - pausedTime;
    //   print("App was paused for ${elapsedTime ~/ 1000} seconds");
    //   prefs.remove('paused_time');
    //   if (minutes >= 0) {
    //     add(SendLocationWithTimerSubEvent());
    //   }
    // }
  }

  /// Stop tracking when the app goes to the background
  void stopTracking() {
    timer?.cancel();
    timer = null;
  }

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<bool> permissionHandler() async {
    final status = await Permission.location.request();

    if (status.isGranted) return true;

    if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
      final context = navigatorKey.currentContext;

      if (context != null) {
        await showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Permission Required'),
            content: const Text(
              'Location permission is required to continue.\n\n'
              'Please enable it in app settings.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () async {
                  Navigator.of(ctx).pop();
                  await openAppSettings();
                },
                child: const Text('Open Settings'),
              ),
            ],
          ),
        );
      } else {
        // Fallback if context is null: maybe log or show a toast/snackbar later
      }

      return false;
    }

    return false;
  }

  TimeOfDay _parseTimeOfDay(String time) {
    final parts = time.split(":");
    if (parts.length != 2) throw FormatException("Invalid time format");
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    return TimeOfDay(hour: hour, minute: minute);
  }

  int timeStringToMillisecondsEpoch(String timeString) {
    try {
      DateFormat format = DateFormat("HH:mm");
      DateTime now = DateTime.now(); // Get current date and time
      DateTime parsedTime = format.parse(timeString);

      // Create a new DateTime object with the current date and parsed time
      DateTime combinedDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        parsedTime.hour,
        parsedTime.minute,
      );
      return combinedDateTime.millisecondsSinceEpoch;
    } catch (e) {
      return 0;
    }
  }

  Future<void> bgOnIos() async {
    String date = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    String locationAddress =
        LocationTracker.instance.lastAddress ?? "Not fetched yet";

    try {
      Position? location = LocationTracker.instance.lastPosition;

      if (location != null) {
        locationAddress = LocationTracker.instance.lastAddress ??
            "Address Not fetched successfully";

        final locationData = EmployeeDbFunctionModel(
          latitude: location.latitude.toString(),
          longitude: location.longitude.toString(),
          address: locationAddress,
          date: date,
          remark: "Live Tracking",
          remark2: "",
          photo: "",
        );

        if (!await isConnected()) {
          await saveLocationOffline(locationData);
        } else {
          try {
            sendLocationToServer(
              locationData,
              onSuccess: (result) async {
                print("✅ Location sent successfully: $result");
                // Notification only on success

                bool isAlreadyPresent = false;
                if (Platform.isAndroid) {
                  final int notificationId = 0;
                  final String notificationTitle = "Location Tracking...";
                  final String notificationBody = "Location sent successfully";

                  // Check active notifications (Android only)
                  final List<ActiveNotification>? activeNotifications =
                      await notification
                          .resolvePlatformSpecificImplementation<
                              AndroidFlutterLocalNotificationsPlugin>()
                          ?.getActiveNotifications();

                  isAlreadyPresent = activeNotifications?.any((n) =>
                          n.id == notificationId &&
                          n.title == notificationTitle &&
                          (n.body ?? "").contains(notificationBody)) ??
                      false;
                } else {
                  final prefs = await SharedPreferences.getInstance();
                  final lastBody = prefs.getString('last_notification_body');

                  if (lastBody != "Location sent successfully") {
                    isAlreadyPresent = false;
                    await prefs.setString(
                        'last_notification_body', "Location sent successfully");
                  }
                }

                if (!isAlreadyPresent) {
                  notification.show(
                    0,
                    "Location Tracking...",
                    "Location sent successfully",
                    NotificationDetails(
                      android: AndroidNotificationDetails(
                        channel.id,
                        channel.name,
                        icon: '@mipmap/ic_launcher',
                        ongoing: true,
                      ),
                      iOS: const DarwinNotificationDetails(
                        presentSound: true,
                        presentAlert: true,
                        presentBadge: true,
                      ),
                    ),
                  );
                }
              },
              onError: (error) async {
                bool isAlreadyPresent = false;

                if (Platform.isAndroid) {
                  final int notificationId = 0;
                  final String notificationTitle = "Location Tracking...";
                  final String notificationBody =
                      "Error while Sending Location";

                  // Check active notifications (Android only)
                  final List<ActiveNotification>? activeNotifications =
                      await notification
                          .resolvePlatformSpecificImplementation<
                              AndroidFlutterLocalNotificationsPlugin>()
                          ?.getActiveNotifications();

                  isAlreadyPresent = activeNotifications?.any((n) =>
                          n.id == notificationId &&
                          n.title == notificationTitle &&
                          (n.body ?? "").contains(notificationBody)) ??
                      false;
                } else {
                  final prefs = await SharedPreferences.getInstance();
                  final lastBody = prefs.getString('last_notification_body');

                  if (lastBody != "Error while Sending Location") {
                    isAlreadyPresent = false;
                    await prefs.setString('last_notification_body',
                        "Error while Sending Location");
                  }
                }

                if (!isAlreadyPresent) {
                  notification.show(
                    0,
                    "Location Tracking...",
                    "Error while Sending Location",
                    NotificationDetails(
                      android: AndroidNotificationDetails(
                        ongoing: true,
                        channel.id,
                        channel.name,
                        icon: '@mipmap/ic_launcher',
                      ),
                      iOS: const DarwinNotificationDetails(
                        presentSound: true,
                        presentAlert: true,
                        presentBadge: true,
                      ),
                    ),
                  );
                  // print("Error in location task: $e");
                }
                print("❌ Failed to send location: $error");
                // Optionally save offline or handle error
              },
            );
            await sendStoredLocations(); // Try to send pending locations
          } catch (e) {
            // Optional: handle or log error
          }
        }
      } else {
        permissionHandler();
      }
    } on PlatformException catch (e) {
      // Handle platform exception silently or log
    } catch (e) {
      // Handle generic errors silently or log
    }
  }

  void sendLocationToServer(
    EmployeeDbFunctionModel locationData, {
    required void Function(String result) onSuccess,
    void Function(Object error)? onError,
  }) {
    EmployeeHomeScreenApi.markLiveGPSAttendance(
      latitude: locationData.latitude,
      longitude: locationData.longitude,
      userName: AppConstants.employeeCode.toString(),
      remark2: "",
      address: locationData.address,
      dateTime: locationData.date,
      remark: locationData.remark,
      selectedImage: "",
      onSuccess: onSuccess,
      onError: onError,
    );
  }

  Future<void> saveLocationOffline(EmployeeDbFunctionModel val) async {
    EmployeeDbFunctions.instance.addLocation(val);
  }

  Future<void> sendStoredLocations() async {
    final locations = await EmployeeDbFunctions.instance.getAllLocation();
    for (var pending in locations) {
      try {
        final response = EmployeeHomeScreenApi.markLiveGPSAttendance(
            latitude: pending.latitude.toString(),
            userName: AppConstants.employeeCode.toString(),
            remark2: "",
            longitude: pending.longitude.toString(),
            address: await fetchAddress(double.parse(pending.latitude),
                double.parse(pending.longitude)),
            dateTime: pending.date,
            remark: "Live Tracking",
            selectedImage: "",
            onSuccess: (success) async {
              await EmployeeDbFunctions.instance.deletePending(pending.date);
            },
            onError: (error) {});
      } catch (e) {
        break;
      }
    }
  }

  Future<bool> isConnected() async {
    try {
      final result = await InternetAddress.lookup('example.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      }
    } on SocketException catch (_) {
      return false;
    }
    return false;
  }

  Future<String> fetchAddress(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates((latitude), (longitude));
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        // Building a complete address
        String address = '';

        if (place.name != null && place.name!.isNotEmpty) {
          address += '${place.name}, ';
        }

        if (place.thoroughfare != null && place.thoroughfare!.isNotEmpty) {
          address += place.thoroughfare!;
          if (place.subThoroughfare != null &&
              place.subThoroughfare!.isNotEmpty) {
            address += ' ${place.subThoroughfare!}';
          }
          address += ', ';
        }

        if (place.subLocality != null && place.subLocality!.isNotEmpty) {
          address += '${place.subLocality}, ';
        }
        if (place.locality != null && place.locality!.isNotEmpty) {
          address += '${place.locality}, ';
        }

        if (place.subAdministrativeArea != null &&
            place.subAdministrativeArea!.isNotEmpty) {
          address += '${place.subAdministrativeArea}, ';
        }
        if (place.administrativeArea != null &&
            place.administrativeArea!.isNotEmpty) {
          address += '${place.administrativeArea}, ';
        }

        if (place.postalCode != null && place.postalCode!.isNotEmpty) {
          address += '${place.postalCode}, ';
        }

        if (place.country != null && place.country!.isNotEmpty) {
          address += place.country.toString();
        }

        // Remove any trailing comma and space
        // print("address =$address");
        return address.replaceAll(RegExp(r', $'), '');
      } else {
        return 'Unknown Address';
      }
    } catch (e) {
      throw Exception();
    }
  }
}
