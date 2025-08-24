import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/data/repository/location_tracker.dart';
import 'package:biometrics/screen/admin/admin_notification/presentation/screen/admin_notification.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/face_match_image/face_match_image_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/mark_attendance/mark_attendance_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as loc;
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_face_api/face_api.dart' as Regula;
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../global/images.dart';
import 'CornerPainter.dart';

class GeofencingMapScreen extends StatefulWidget {
  final String areaRadius1;
  final String lot1;
  final String log1;
  final String areaRadius2;
  final String lot2;
  final String log2;
  final String areaRadius3;
  final String lot3;
  final String log3;
  final String areaRadius4;
  final String lot4;
  final String log4;
  final String areaRadius5;
  final String lot5;
  final String log5;
  final bool isFaceDetection;

  const GeofencingMapScreen({
    super.key,
    required this.areaRadius1,
    required this.lot1,
    required this.log1,
    required this.areaRadius2,
    required this.lot2,
    required this.log2,
    required this.areaRadius3,
    required this.lot3,
    required this.log3,
    required this.areaRadius4,
    required this.lot4,
    required this.log4,
    required this.areaRadius5,
    required this.lot5,
    required this.log5,
    required this.isFaceDetection,
  });

  @override
  _GeofencingMapScreenState createState() => _GeofencingMapScreenState();
}

class _GeofencingMapScreenState extends State<GeofencingMapScreen> {
  GoogleMapController? _mapController;
  loc.Location location = loc.Location();
  StreamSubscription<loc.LocationData>? _locationSubscription;
  loc.LocationData? currentLocation;
  final ImagePicker _picker = ImagePicker();
  String locationAddress = "Unknown Location";
  StreamSubscription? _faceMatchSubscription;
  StreamSubscription<LocationModel>? _trackerStreamSub;
  LatLng? lastUpdatedLatLng;

  List<LatLng> destinationLocations = [];
  List<double> areaRadius = [];
  var image1 = Regula.MatchFacesImage();
  var image2 = Regula.MatchFacesImage();
  var img1 = Image.asset('assets/images/portrait.png');
  var img2 = Image.asset('assets/images/portrait.png');
  String _similarity = "nil";
  String _liveness = "nil";
  bool isCameraEnabled = false;
  String? _dateTime;

  @override
  void initState() {
    super.initState();
    cameraEnabling();
    initializeLocationsAndRadius();
    requestLocationPermission();
    initPlatformState();
    fetchFaceMatchPhoto();

    const EventChannel('flutter_face_api/event/video_encoder_completion')
        .receiveBroadcastStream()
        .listen((event) {
      var completion =
          Regula.VideoEncoderCompletion.fromJson(json.decode(event))!;
      //print("VideoEncoderCompletion:");
      //print("    success:  ${completion.success}");
      //print("    transactionId:  ${completion.transactionId}");
    });
    const EventChannel('flutter_face_api/event/onCustomButtonTappedEvent')
        .receiveBroadcastStream()
        .listen((event) {
      //print("Pressed button with id: $event");
    });
    const EventChannel('flutter_face_api/event/livenessNotification')
        .receiveBroadcastStream()
        .listen((event) {
      var notification =
          Regula.LivenessNotification.fromJson(json.decode(event));
      //print("LivenessProcessStatus: ${notification!.status}");
    });
  }

  Future<void> cameraEnabling() async {
    final cameraPermission = await Permission.camera.status;
    //print(cameraPermission);
    if (cameraPermission == PermissionStatus.permanentlyDenied) {
      // AppConstants.customSnackBar(
      //     ctx: context,
      //     msg:
      //         "Camera permission permanently denied. Please enable from Settings.",
      //     isSuccess: false);

      customDialog();
      return;
    } else {
      if (cameraPermission == PermissionStatus.denied) {
        final status = await Permission.camera.request();
        //print("result=$status");
        if (status.isDenied || status.isPermanentlyDenied) {
          // AppConstants.customSnackBar(
          //     ctx: context,
          //     msg: "Please Enable Camera Permission From Setting",
          //     isSuccess: false);
          customDialog();
          return;
        }
      }
    }
    isCameraEnabled = true;
  }

  customDialog() {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text("Please Enable Camera"),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                AppConstants.customSnackBar(
                    ctx: context,
                    msg: "Please Enable Camera Permission From Setting",
                    isSuccess: false);
              },
              child: const Text("No")),
          TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await Geolocator.openAppSettings();
              },
              child: const Text("Open Settings")),
        ],
      ),
    );
  }

  Future<void> initPlatformState() async {
    Regula.FaceSDK.init().then((json) {
      var response = jsonDecode(json);
      if (!response["success"]) {
        //print("Init failed: ");
        //print(json);
      }
    });
  }

  Future<void> fetchFaceMatchPhoto() async {
    final bloc = BlocProvider.of<FaceMatchBloc>(context);
    bloc.add(FetchFaceMatchPhoto());
    _faceMatchSubscription = bloc.stream.listen((state) {
      if (state is FaceMatchSuccess) {
        setImage(
            true, base64Decode(state.similarity), Regula.ImageType.PRINTED);
        // _openCameraForSecondImage();
      } else if (state is FaceMatchFailure) {
        //print("Error fetching image: ${state.error}");
      }
    });
  }

  Future<void> _showRemarkDialog() async {
    await cameraEnabling();
    if (!isCameraEnabled) {
      AppConstants.customSnackBar(
          ctx: context,
          msg: "Please enable camera permission",
          isSuccess: false);
      return;
    }
    TextEditingController remarkController = TextEditingController();

    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Enter Remark'),
          content: TextFormField(
            controller: remarkController,
            decoration: const InputDecoration(hintText: 'Enter your remark'),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                String remark = remarkController.text.trim();
                if (remark.isNotEmpty) {
                  Navigator.of(context).pop();
                  _openCameraForSecondImage(remark);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter a remark.'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _openCameraForSecondImage(String remark) async {
    if (currentLocation != null) {
      LatLng currentLatLng = LatLng(
        currentLocation!.latitude!,
        currentLocation!.longitude!,
      );

      bool isInsideAnyCircle = false;

      for (LatLng destination in destinationLocations) {
        for (int i = 0; i < destinationLocations.length; i++) {
          double distance =
              haversineDistance(currentLatLng, destinationLocations[i]);
          double currentRadius = areaRadius[i];

          if (distance <= currentRadius) {
            isInsideAnyCircle = true;
            break;
          }
        }
      }

      if (widget.isFaceDetection) {
        String latitude = currentLocation!.latitude?.toString() ?? '';
        String longitude = currentLocation!.longitude?.toString() ?? '';
        String dateTime =
            DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

        if (latitude.isEmpty || longitude.isEmpty || image2 == null) {
          String message = 'Please ensure all fields are filled.';
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }

        Regula.FaceSDK.presentFaceCaptureActivity().then((result) async {
          var response =
              Regula.FaceCaptureResponse.fromJson(json.decode(result))!;
          if (response.image != null && response.image!.bitmap != null) {
            Uint8List originalImage =
                base64Decode(response.image!.bitmap!.replaceAll("\n", ""));

            // Compress the image
            Uint8List? compressedImage =
                await FlutterImageCompress.compressWithList(
              originalImage,
              quality: 50,
            );

            if (compressedImage != null) {
              // Save to file
              final dir = await getApplicationDocumentsDirectory();
              final name =
                  'attendance_${DateTime.now().millisecondsSinceEpoch}.jpg';
              final path = '${dir.path}/$name';
              await File(path).writeAsBytes(compressedImage);

              // Save path in SharedPreferences
              final prefs = await SharedPreferences.getInstance();
              await prefs.setString('attendance_image_path', path);

              setImage(false, compressedImage, Regula.ImageType.LIVE);

              matchFaces(
                  latitude, longitude, dateTime, compressedImage, remark);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Failed to compress image'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          }
        });
      } else if (isInsideAnyCircle && !widget.isFaceDetection) {
        String latitude = currentLocation!.latitude?.toString() ?? '';
        String longitude = currentLocation!.longitude?.toString() ?? '';
        String dateTime =
            DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

        if (latitude.isEmpty || longitude.isEmpty) {
          String message = 'Unable to get location. please check and try again';
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }

        final image = await _picker.pickImage(
          source: ImageSource.camera,
          preferredCameraDevice: CameraDevice.front,
        );

        if (image != null) {
          Uint8List? imageInUint = await image.readAsBytes();

          // Compress the image
          Uint8List? compressedImage =
              await FlutterImageCompress.compressWithList(
            imageInUint,
            quality: 50,
          );

          // Save to file
          final dir = await getApplicationDocumentsDirectory();
          final name =
              'attendance_${DateTime.now().millisecondsSinceEpoch}.jpg';
          final path = '${dir.path}/$name';
          await File(path).writeAsBytes(compressedImage);

          // Save path in SharedPreferences
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('attendance_image_path', path);

          // Convert to base64 and submit
          String base64Image = base64Encode(compressedImage);

          BlocProvider.of<MarkAttendanceBloc>(context).add(
            SubmitAttendanceEvent(
              isGpsAttendance: false,
              latitude: latitude,
              longitude: longitude,
              remark2: "2",
              address: locationAddress,
              dateTime: dateTime,
              selectedImage: base64Image,
              remark: remark,
            ),
          );
        } else {
          AppConstants.customSnackBar(
            ctx: context,
            msg: "Please Select An Image",
            isSuccess: false,
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Not in Radius: You are outside the radius.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  setImage(bool first, Uint8List? imageFile, int type) {
    if (imageFile == null) return;
    setState(() => _similarity = "nil");
    if (first) {
      image1.bitmap = base64Encode(imageFile);
      image1.imageType = type;
      setState(() {
        img1 = Image.memory(imageFile);
        _liveness = "nil";
      });
    } else {
      image2.bitmap = base64Encode(imageFile);
      image2.imageType = type;
      setState(() => img2 = Image.memory(imageFile));
    }
  }

  Future<void> matchFaces(String latitude, String longitude, String dateTime,
      Uint8List compressedImage, String remark) async {
    if (image1.bitmap == null || image1.bitmap == "") {
      return;
    }

    setState(() => _similarity = "Processing...");

    var request = Regula.MatchFacesRequest();
    request.images = [image1, image2];

    final value = await Regula.FaceSDK.matchFaces(jsonEncode(request));
    var response = Regula.MatchFacesResponse.fromJson(json.decode(value));
    final str = await Regula.FaceSDK.matchFacesSimilarityThresholdSplit(
      jsonEncode(response!.results),
      0.75,
    );

    var split =
        Regula.MatchFacesSimilarityThresholdSplit.fromJson(json.decode(str));
    String similarityText = split!.matchedFaces.isNotEmpty
        ? ("${(split.matchedFaces[0]!.similarity! * 100).toStringAsFixed(2)}%")
        : "error";

    setState(() {
      _similarity = similarityText;
    });

    double similarityValue =
        double.tryParse(_similarity.replaceAll('%', '')) ?? 0.0;

    if (similarityValue >= 50.00) {
      //print("////////////// Passing compressed image in API //////////");
      if (mounted) {
        // Convert compressed image to base64 string
        String base64Image = base64Encode(compressedImage);

        BlocProvider.of<MarkAttendanceBloc>(context).add(
          SubmitAttendanceEvent(
            isGpsAttendance: false,
            latitude: latitude,
            longitude: longitude,
            address: locationAddress,
            remark2: "3",
            dateTime: dateTime,
            selectedImage: base64Image,
            // Passing base64-encoded compressed image here
            remark: remark,
          ),
        );
      }
    } else {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 30, vertical: 60),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: Colors.red, width: 2),
          ),
          backgroundColor: const Color(0xFFF8F6FB),
          // Light background
          contentPadding: EdgeInsets.zero,
          content: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.85,
              minWidth: 300,
              maxWidth: 400,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 180,
                        height: 120,
                        margin: const EdgeInsets.all(10),
                        child: Image.memory(
                          compressedImage,
                          fit: BoxFit.cover,
                        ),
                      ),
                      // Corner decorations (you already have CornerPainter)
                      Positioned(
                        top: 0,
                        left: 0,
                        child: CustomPaint(
                          size: const Size(30, 30),
                          painter: CornerPainter(top: true, left: true),
                        ),
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: CustomPaint(
                          size: const Size(30, 30),
                          painter: CornerPainter(top: true, right: true),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        child: CustomPaint(
                          size: const Size(30, 30),
                          painter: CornerPainter(bottom: true, left: true),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CustomPaint(
                          size: const Size(30, 30),
                          painter: CornerPainter(bottom: true, right: true),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// Red Cross
                  const Icon(Icons.close, color: Colors.red, size: 48),

                  const SizedBox(height: 12),

                  /// 🔴 "Face not matched"
                  const Text(
                    "Face not matched",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 16),

                  /// 🟥 Boxed first line
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.red),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "Your face could not be verified\nwith the employee database.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.red,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// 🛑 Emphasis line
                  const Text(
                    "Please Contact",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    "HR or the Admin for further assistance.",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.red,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 16),

                  /// ✅ Green retry text
                  const Text(
                    "PLEASE TRY AGAIN",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// 🟠 Circular OK button
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appColors.primaryColor,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 14),
                    ),
                    child: const Text(
                      "OK",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
  }

  void initializeLocationsAndRadius() {
    destinationLocations = [
      if (widget.log1 != "" || widget.lot1 != "")
        LatLng(double.parse(widget.lot1), double.parse(widget.log1)),
      if (widget.log2 != "" || widget.lot2 != "")
        LatLng(double.parse(widget.lot2), double.parse(widget.log2)),
      if (widget.log3 != "" || widget.lot3 != "")
        LatLng(double.parse(widget.lot3), double.parse(widget.log3)),
      if (widget.log4 != "" || widget.lot4 != "")
        LatLng(double.parse(widget.lot4), double.parse(widget.log4)),
      if (widget.log5 != "" || widget.lot5 != "")
        LatLng(double.parse(widget.lot5), double.parse(widget.log5)),
    ];

    areaRadius = [
      if (widget.areaRadius1 != "") double.parse(widget.areaRadius1),
      if (widget.areaRadius2 != "") double.parse(widget.areaRadius2),
      if (widget.areaRadius3 != "") double.parse(widget.areaRadius3),
      if (widget.areaRadius4 != "") double.parse(widget.areaRadius4),
      if (widget.areaRadius5 != "") double.parse(widget.areaRadius5),
    ];
  }

  final Set<Marker> _markers = {};
  final Set<Circle> _circles = {};
  bool _isMapInitialized = false;
  final bool _attendanceMarked = false;

  Future<void> requestLocationPermission() async {
    bool serviceEnabled;
    loc.PermissionStatus permissionGranted;

    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) return;
    }

    permissionGranted = await location.hasPermission();
    if (permissionGranted == loc.PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != loc.PermissionStatus.granted) return;
    }

    location.changeSettings(accuracy: loc.LocationAccuracy.high);
    getCurrentLocation();
  }

  void getCurrentLocation() async {
    try {
      // Step 1: Try to get last known position immediately
      Position? lastKnownPosition = LocationTracker.instance.lastPosition;

      if (lastKnownPosition != null) {
        currentLocation = loc.LocationData.fromMap({
          "latitude": lastKnownPosition.latitude,
          "longitude": lastKnownPosition.longitude,
          "accuracy": lastKnownPosition.accuracy,
          "altitude": lastKnownPosition.altitude,
          "speed": 0.0,
          "speed_accuracy": 0.0,
          "heading": 0.0,
          "time": DateTime.now().millisecondsSinceEpoch.toDouble(),
          "isMock": false,
        });

        addCurrentLocMarker(currentLocation!);
        await _updateAddress(currentLocation!);

        if (_isMapInitialized) {
          _mapController?.animateCamera(CameraUpdate.newLatLngZoom(
            LatLng(currentLocation!.latitude!, currentLocation!.longitude!),
            15.0,
          ));
        }
      }

      // Step 2: Listen to LocationTracker's stream
      _trackerStreamSub?.cancel(); // avoid duplicate listeners
      _trackerStreamSub =
          LocationTracker.instance.positionStream.listen((locationModel) async {
        final position = locationModel.position;
        if (position == null) return;

        final newLoc = loc.LocationData.fromMap({
          "latitude": position.latitude,
          "longitude": position.longitude,
          "accuracy": position.accuracy,
          "altitude": position.altitude,
          "speed": 0.0,
          "speed_accuracy": 0.0,
          "heading": 0.0,
          "time": DateTime.now().millisecondsSinceEpoch.toDouble(),
          "isMock": false,
        });

        setState(() {
          currentLocation = newLoc;
        });

        LatLng newLatLng = LatLng(newLoc.latitude!, newLoc.longitude!);

        // Update marker/address/map only if user moved significantly
        if (lastUpdatedLatLng == null ||
            _calculateDistance(lastUpdatedLatLng!, newLatLng) > 50) {
          lastUpdatedLatLng = newLatLng;

          await _updateAddress(newLoc);
          addCurrentLocMarker(newLoc);

          if (_isMapInitialized) {
            _mapController?.animateCamera(CameraUpdate.newLatLng(newLatLng));
          }
        }
      });
    } catch (e) {
      print("Error in getting location: $e");
    }
  }

  Future<void> _updateAddress(loc.LocationData locationData) async {
    try {
      locationAddress =
          LocationTracker.instance.lastAddress ?? "Fetching Address";
    } catch (e) {
      locationAddress = "Failed to get address";
      print("Reverse geocoding failed: $e");
    }
  }

  double _calculateDistance(LatLng start, LatLng end) {
    const double earthRadius = 6371000; // meters
    final dLat = _degreesToRadians(end.latitude - start.latitude);
    final dLng = _degreesToRadians(end.longitude - start.longitude);

    final a = (sin(dLat / 2) * sin(dLat / 2)) +
        cos(_degreesToRadians(start.latitude)) *
            cos(_degreesToRadians(end.latitude)) *
            (sin(dLng / 2) * sin(dLng / 2));

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }

  double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }

  void addCurrentLocMarker(loc.LocationData locationData) {
    Marker currentLocMarker = Marker(
      markerId: const MarkerId('currentLocation'),
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      position: LatLng(locationData.latitude!, locationData.longitude!),
      infoWindow: const InfoWindow(
        title: 'Current Location',
        snippet: 'Your current location',
      ),
    );

    setState(() {
      _markers.add(currentLocMarker);
    });

    addDestinationMarkersAndCircles();
  }

  void addDestinationMarkersAndCircles() {
    for (int i = 0; i < destinationLocations.length; i++) {
      Marker destinationMarker = Marker(
        markerId: MarkerId('destinationLocation_$i'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        position: destinationLocations[i],
        infoWindow: InfoWindow(
          title: 'Destination Location ${i + 1}',
          snippet: 'Geofence center',
        ),
      );

      Circle destinationCircle = Circle(
        circleId: CircleId('geo_fence_$i'),
        center: destinationLocations[i],
        radius: areaRadius[i],
        strokeWidth: 2,
        strokeColor: Colors.green,
        fillColor: Colors.green.withValues(alpha: 15),
      );

      setState(() {
        _markers.add(destinationMarker);
        _circles.add(destinationCircle);
      });
    }
  }

  double haversineDistance(LatLng player1, LatLng player2) {
    double lat1 = player1.latitude;
    double lon1 = player1.longitude;
    double lat2 = player2.latitude;
    double lon2 = player2.longitude;

    var R = 6371e3;
    var phi1 = (lat1 * pi) / 180;
    var phi2 = (lat2 * pi) / 180;
    var deltaPhi = ((lat2 - lat1) * pi) / 180;
    var deltaLambda = ((lon2 - lon1) * pi) / 180;

    var a = sin(deltaPhi / 2) * sin(deltaPhi / 2) +
        cos(phi1) * cos(phi2) * sin(deltaLambda / 2) * sin(deltaLambda / 2);
    var c = 2 * atan2(sqrt(a), sqrt(1 - a));

    var distance = R * c;
    return distance;
  }

  Widget createImage(
    image,
  ) =>
      Material(
          child: Container(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: Image(height: 150, width: 150, image: image),
        ),
      ));

  @override
  void dispose() {
    super.dispose();
    _trackerStreamSub?.cancel();
    _faceMatchSubscription?.cancel();
    _locationSubscription?.cancel();
    _mapController?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _dateTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: appColors.orangeRedHeader,
            ),
            height: 240.h,
          ),
          Column(
            children: [
              SizedBox(
                height: 130.h,
              ),

              Expanded(
                child: BlocListener<MarkAttendanceBloc, MarkAttendanceState>(
                  listener: (context, state) {
                    if (state is MarkAttendanceSuccess) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return FutureBuilder<SharedPreferences>(
                            future: SharedPreferences.getInstance(),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) {
                                return const Center(
                                    child: CircularProgressIndicator());
                              }

                              final prefs = snapshot.data!;
                              final String? imagePath =
                                  prefs.getString('attendance_image_path');
                              final bool fileExists = imagePath != null &&
                                  File(imagePath).existsSync();

                              return AlertDialog(
                                insetPadding: const EdgeInsets.symmetric(
                                    horizontal: 30, vertical: 60),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                contentPadding: EdgeInsets.zero,
                                content: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxHeight:
                                        MediaQuery.of(context).size.height *
                                            0.75,
                                    minWidth: 300,
                                    maxWidth: 400,
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Colors.green, width: 3),
                                    ),
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      // 👈 Keeps dialog tight
                                      children: [
                                        // Image with corner markers
                                        Stack(
                                          children: [
                                            Container(
                                              width: 80,
                                              height: 80,
                                              margin: const EdgeInsets.all(10),
                                              child: fileExists
                                                  ? ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              6),
                                                      child: Image.file(
                                                          File(imagePath),
                                                          fit: BoxFit.cover),
                                                    )
                                                  : const Icon(Icons.person,
                                                      size: 80),
                                            ),
                                            // Corner decorators
                                            Positioned(
                                              top: 0,
                                              left: 0,
                                              child: CustomPaint(
                                                  size: Size(30, 30),
                                                  painter: CornerPainter(
                                                      top: true, left: true)),
                                            ),
                                            Positioned(
                                              top: 0,
                                              right: 0,
                                              child: CustomPaint(
                                                  size: Size(30, 30),
                                                  painter: CornerPainter(
                                                      top: true, right: true)),
                                            ),
                                            Positioned(
                                              bottom: 0,
                                              left: 0,
                                              child: CustomPaint(
                                                  size: Size(30, 30),
                                                  painter: CornerPainter(
                                                      bottom: true,
                                                      left: true)),
                                            ),
                                            Positioned(
                                              bottom: 0,
                                              right: 0,
                                              child: CustomPaint(
                                                  size: Size(30, 30),
                                                  painter: CornerPainter(
                                                      bottom: true,
                                                      right: true)),
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 8),

                                        Transform.translate(
                                          offset: const Offset(0, -10),
                                          child: Image.asset(
                                            assetsImage().tickIcon,
                                            color: Colors.green,
                                            height: 40,
                                            width: 40,
                                            fit: BoxFit.contain,
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        const Text(
                                          "Attendance Marked Successfully",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green,
                                          ),
                                        ),

                                        const SizedBox(height: 8),

                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            if (state.response?.isNotEmpty ??
                                                false)
                                              Text(state.response!,
                                                  textAlign: TextAlign.center),
                                            if (state.remark?.isNotEmpty ??
                                                false)
                                              Text("Remark: ${state.remark}",
                                                  textAlign: TextAlign.center),
                                            Text("Date: $_dateTime",
                                                textAlign: TextAlign.center),
                                            Text(
                                                "Attendance Mode: ${state.attendanceMode}",
                                                textAlign: TextAlign.center),
                                          ],
                                        ),

                                        const SizedBox(height: 16),

                                        ElevatedButton(
                                          onPressed: () =>
                                              Navigator.of(context).pop(),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                appColors.primaryColor,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 24, vertical: 12),
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(4)),
                                          ),
                                          child: const Text(
                                            "OK",
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    } else if (state is MarkAttendanceFailure) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content:
                              Text('Failed to Mark Attendance: ${state.error}'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: currentLocation != null
                          ? LatLng(currentLocation!.latitude!,
                              currentLocation!.longitude!)
                          : const LatLng(30.313749, 76.418953),
                      zoom: 14.0,
                    ),
                    onMapCreated: (GoogleMapController controller) {
                      _mapController = controller;
                      _isMapInitialized = true;

                      if (currentLocation != null) {
                        _mapController
                            ?.animateCamera(CameraUpdate.newLatLngZoom(
                          LatLng(currentLocation!.latitude!,
                              currentLocation!.longitude!),
                          15.0,
                        ));
                      }
                    },
                    markers: _markers,
                    circles: _circles,
                    myLocationEnabled: true,
                    myLocationButtonEnabled: true,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      "Current Location: $locationAddress",
                      style: const TextStyle(fontSize: 16.0),
                    ),
                    const SizedBox(height: 10),
                    _similarity == "Processing..."
                        ? const Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            onPressed:
                                _attendanceMarked ? null : _showRemarkDialog,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: appColors.primaryColor,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 90.w, vertical: 10.h),
                            ),
                            child: Text(
                              "Mark Attendance",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 16.sp,
                                color: Colors.white,
                              ),
                            ),
                          ),
                  ],
                ),
              ),
              // Text("Similarity: $_similarity",
              //     style: const TextStyle(fontSize: 18)),
            ],
          ),
          Positioned(
            top: 10.h,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.all(25.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      height: 45,
                      width: 45,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white, // border का color
                          width: 2, // border की मोटाई
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 2,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Image.asset(
                        assetsImage().backIcon,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Text(
                    AppConstants.employeeCode != null
                        ? AppConstants.employeeCode!
                        : "User Name",
                    style: TextStyle(fontSize: 20.sp, color: Colors.white),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                        color: Colors.black26, shape: BoxShape.circle),
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AdminNotification(
                              isFromHome: false,
                            ),
                          ),
                        );
                      },
                      icon:
                          const Icon(Icons.notifications, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
