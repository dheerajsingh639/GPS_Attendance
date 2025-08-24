import 'dart:convert';

// import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_notification/data/model/admin_notification_model.dart';

// import 'package:biometrics/screen/admin/admin_notification/data/repository/admin_notification_api.dart';
import 'package:biometrics/screen/admin/admin_notification/data/repository/db_functions/admin_notification_db_functions.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
part 'admin_notification_event.dart';
part 'admin_notification_state.dart';

class AdminNotificationBloc extends Bloc<AdminNotificationEvent, AdminNotificationState> {
  AdminNotificationBloc() : super(AdminNotificationInitialState()) {
    on<AdminNotificationCheckEvent>((event, emit) async {
      await initializeFirebaseMessaging();
      // if (result && AppConstants.userType != "Emp") {
      //   await AdminNotificationApi.sendFirebaseToken(firebaseToken!);
      // }
    });
    on<AdminNotificationGetAllNotificationEvent>(
      (event, emit) async {
        // ////print("keriyo");
        notificationList =
            await AdminNotificationDbFunctions().getAllNotification();
        if (notificationList.isNotEmpty) {
          sortNotification();
        }
        findUnreadNotification();

        emit(AdminNotificationGotAllNotificationState());
      },
    );
    on<AdminNotificationAddNotificationEvent>(
      (event, emit) async {
        await AdminNotificationDbFunctions().addNotification(event.message);
        emit(AdminNotificationAddedNotificationState());
        add(AdminNotificationGetAllNotificationEvent());
      },
    );

    // on<AdminNotificationAddBGNotificationEvent>(
    //   (event, emit) async {
    //     final List<String> res = event.data[0].toString().split(",");
    //     // ////print("bloc l vanno ${res[0]} - ${event.data}");
    //     AdminNotificationAddNotificationEvent(
    //         message: AdminNotificationModel(
    //             index: (res[0]),
    //             title: res[1],
    //             subTitle: res[2],
    //             date: res[3],
    //             isRead: false));
    //     // emit(AdminNotificationAddedNotificationState());
    //     // add(AdminNotificationGetAllNotificationEvent());
    //   },
    // );

    on<AdminNotificationAddBGNotificationEvent>(
          (event, emit) async {
        final List<String> res = event.data[0].toString().split(",");

        final message = AdminNotificationModel(
          index: res[0],
          title: res[1],
          subTitle: res[2],
          date: res[3],
          isRead: false,
        );

        print(
            'Notification Index: ${message.index}, Title: ${message.title}, Subtitle: ${message.subTitle}, Date: ${message.date}, IsRead: ${message.isRead}'
        );

        // Optionally add to Bloc
        add(AdminNotificationAddNotificationEvent(message: message));
      },
    );


    on<AdminNotificationUpdateNotificationEvent>(
      (event, emit) async {
        await AdminNotificationDbFunctions().updateNotification(event.message);
        emit(AdminNotificationUpdatedNotificationState());
        add(AdminNotificationGetAllNotificationEvent());
      },
    );
    on<AdminNotificationDeleteAllNotificationEvent>(
      (event, emit) async {
        await AdminNotificationDbFunctions().deleteAllNotification();
        add(AdminNotificationGetAllNotificationEvent());
        emit(AdminNotificationDeletedAllNotificationState());
      },
    );
  }

  bool notificationsAllowed = false;
  String? firebaseToken;
  int unreadNotifications = 0;
  List<AdminNotificationModel> notificationList = [];
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'This channel is used for important notifications.',
    importance: Importance.high,
  );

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
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    FirebaseMessaging.onMessageOpenedApp.listen(_handleTapMessage);

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      // ////print('User granted permission');
      notificationsAllowed = true;
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      // ////print('User granted provisional permission');
      notificationsAllowed = true;
    } else {
      // ////print('User declined or has not accepted permission');
      notificationsAllowed = false;
    }

    try {
      firebaseToken = await FirebaseMessaging.instance.getToken();
      // print("This is firebase token: $firebaseToken");

      if (firebaseToken != null && firebaseToken!.isNotEmpty) {
        return true;
      }
    } catch (e) {
      // ////print("Error getting Firebase token: $e");
    }
    return false;
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;
    if (notification != null) {
      add(AdminNotificationAddNotificationEvent(
          message: AdminNotificationModel(
              index: message.messageId ??
                  (DateTime.now().millisecondsSinceEpoch.toString().substring(
                      (DateTime.now().millisecondsSinceEpoch)
                              .toString()
                              .length ~/
                          2)),
              title: notification.title.toString(),
              subTitle: notification.body.toString(),
              date: DateFormat("d-MM-y hh:mm:ss").format(DateTime.now()),
              isRead: false)));
      await _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            channelDescription: _channel.description,
            icon: android?.smallIcon,
            // color: const Color(0xFF2196F3),
            // Customize notification style here
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: const DarwinNotificationDetails(
              presentAlert: true,
              presentBadge: true,
              presentSound: true,
              presentBanner: true),
        ),
        payload: json.encode(message.data),
      );
    }
  }

  Future<void> _handleTapMessage(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    if (notification != null) {
      add(AdminNotificationAddNotificationEvent(
          message: AdminNotificationModel(
              index: message.messageId ??
                  (DateTime.now().millisecondsSinceEpoch.toString().substring(
                      (DateTime.now().millisecondsSinceEpoch)
                              .toString()
                              .length ~/
                          2)),
              title: notification.title.toString(),
              subTitle: notification.body.toString(),
              date: DateFormat("d-MM-y hh:mm:ss").format(DateTime.now()),
              isRead: false)));
    }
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

    await _localNotifications.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) {
        // Handle notification tap
      },
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);
  }

  sortNotification() {
    return notificationList.sort((a, b) {
      final splitedDate1 = a.date.split(" ");
      final splitedDate2 = b.date.split(" ");
      final dateSplited1 = splitedDate1[0].split("-");
      final dateSplited2 = splitedDate2[0].split("-");
      final date1 = "${dateSplited1[2]}-${dateSplited1[1]}-${dateSplited1[0]}";
      final date2 = "${dateSplited2[2]}-${dateSplited2[1]}-${dateSplited2[0]}";

      return DateFormat("yyyy-MM-d HH:mm:ss")
          .parse("$date2 ${splitedDate2[1]}")
          .compareTo(DateFormat("yyyy-MM-d HH:mm:ss")
              .parse("$date1 ${splitedDate1[1]}"));
    });
  }

  findUnreadNotification() {
    unreadNotifications = 0;
    for (int i = 0; i < notificationList.length; i++) {
      if (!notificationList[i].isRead) {
        unreadNotifications++;
      }
    }
  }
}


Future<void> handleBackGroundMessage(RemoteMessage message) async {
  //log('Background noti');
  if (message.notification != null) {
    RemoteNotification? notification = message.notification;

    AdminNotificationDbFunctions().addBackgroundNotification(
        AdminNotificationModel(
            index: message.messageId ??
                (DateTime.now().millisecondsSinceEpoch.toString().substring(
                    (DateTime.now().millisecondsSinceEpoch).toString().length ~/
                        2)),
            title: notification!.title.toString(),
            subTitle: notification.body.toString(),
            date: DateFormat("d-MM-y hh:mm:ss").format(DateTime.now()),
            isRead: false));
  }
}
