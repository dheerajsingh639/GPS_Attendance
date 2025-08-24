import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/data/repository/location_tracker.dart';
import 'package:biometrics/screen/admin/admin_notification/presentation/screen/admin_notification.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/mark_attendance/mark_attendance_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../../global/colors.dart';
import '../../../../../../../global/images.dart';
import '../../../../../../admin/admin_notification/presentation/bloc/admin_notification_bloc.dart';
import 'CornerPainter.dart';

class CustomScreen extends StatefulWidget {
  const CustomScreen({
    super.key,
  });

  @override
  State<CustomScreen> createState() => _CustomScreenState();
}

class _CustomScreenState extends State<CustomScreen> {
  String? _latitude = "Fetching latitude...";
  String? _longitude = "Fetching longitude...";
  String? _address = "Fetching location, please Wait...";
  String? _dateTime;
  XFile? _selectedImage;
  File? savedImageFile;
  final ImagePicker _picker = ImagePicker();
bool _isLoading = false;

  // bool isLoading = false;
  bool isLocationEnabled = false;
  bool isCameraEnabled = false;
  bool isChecked = false;
  bool isFromCamera = false;
  late final AppLifecycleListener _lifecycleListener;

  @override
  void initState() {
    super.initState();

    cameraEnabling();
    locationEnabling();
    _lifecycleListener = AppLifecycleListener(
      onStateChange: (value) async {
        if (value == AppLifecycleState.resumed && !isChecked && !isFromCamera) {
          isChecked = true;
        } else if (value == AppLifecycleState.inactive) {
          isChecked = false;
        }
      },
    );

  }

  @override
  void dispose() {
    _lifecycleListener.dispose();
    super.dispose();
  }

Future<void> locationEnabling() async{
  final isLocationOn = await Geolocator.isLocationServiceEnabled();
    final isPermitted = await Geolocator.checkPermission();
    if (isPermitted == LocationPermission.denied ||
        isPermitted == LocationPermission.deniedForever) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: const Text(
              "Location Permission is denied.Please enable location permission"),
          actions: [
            TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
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
    } else if (!isLocationOn) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: const Text("Please enable location Services"),
          actions: [
            TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text("No")),
            TextButton(
                onPressed: () async {
                  Navigator.of(context).pop();
                  if (Platform.isAndroid) {
                    await Geolocator.openLocationSettings();
                  } else if (Platform.isIOS) {
                    await openAppSettings();
                  }
                },
                child: const Text("Open Settings")),
          ],
        ),
      );
    }
}
Future<void> cameraEnabling() async {
  final status = await Permission.camera.status;

  if (status.isPermanentlyDenied) {
    // User has permanently denied permission, open settings
    customDialog(); // Show your dialog to inform user
    return;
  }

  if (status.isDenied) {
    final newStatus = await Permission.camera.request();

    if (newStatus.isDenied || newStatus.isPermanentlyDenied) {
      customDialog(); // Again, user didn't grant permission
      return;
    }
  }

  // ✅ Permission granted
  isCameraEnabled = true;
}


  customDialog() {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: const Text("Please Enable Camera"),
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

  Future<void> _fetchAddress() async {
    if (_latitude == null || _longitude == null) return;
    if (_latitude!.startsWith("Fetching") ||
        _longitude!.startsWith("Fetching")) {
      return;
    }

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        double.parse(_latitude!),
        double.parse(_longitude!),
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        String address = [
          place.name,
          place.thoroughfare,
          place.subThoroughfare,
          place.subLocality,
          place.locality,
          place.subAdministrativeArea,
          place.administrativeArea,
          place.postalCode,
          place.country
        ]
            .where((part) => part != null && part.trim().isNotEmpty)
            .map((part) => part!.trim())
            .join(', ');

        if (!mounted) return;
        setState(() {
          _address = address;
          _dateTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
        });
      } else {
        if (!mounted) return;
        setState(() {
          _address = 'Unknown Address';
        });
      }
    } on PlatformException {
      if (!mounted) return;
      setState(() {
        _address = "Can't fetch location address";
      });
    }
  }

  Future<void> showRemarkDialog() async {
    final isLocationOn = await Geolocator.isLocationServiceEnabled();
    final isPermitted = await Geolocator.checkPermission();
    if (isPermitted == LocationPermission.denied ||
        isPermitted == LocationPermission.deniedForever) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: const Text(
              "Location Permission is denied.Please enable location permission"),
          actions: [
            TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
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
    } else if (!isLocationOn) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: const Text("Please enable location Services"),
          actions: [
            TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text("No")),
            TextButton(
                onPressed: () async {
                  Navigator.of(context).pop();
                  if (Platform.isAndroid) {
                    await Geolocator.openLocationSettings();
                  } else if (Platform.isIOS) {
                    await openAppSettings();
                  }
                },
                child: const Text("Open Settings")),
          ],
        ),
      );
    } else {
      await cameraEnabling();
      if (!isCameraEnabled) return;
      TextEditingController remarkController = TextEditingController();

      return showDialog(
        barrierDismissible: false,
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
                    _handleCheckInOut(remark);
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
      // }
    }
  }


Future<String> _getTemporaryFilePath(String base64Image) async {
  List<int> imageBytes = base64Decode(base64Image);
  Uint8List uint8List = Uint8List.fromList(imageBytes);

  // Save to file
  File imageFile = File('${Directory.systemTemp.path}/saved_image.png');
  await imageFile.writeAsBytes(uint8List);

  // Get image dimensions using callback
  ui.decodeImageFromList(uint8List, (ui.Image img) {
    debugPrint('Image dimensions: ${img.width}x${img.height}');
  });

  return imageFile.path;
}

  Future<void> _handleCheckInOut(String remark) async {
    isFromCamera = true;
    final prefs = await SharedPreferences.getInstance();
    bool isLocationEnabled = await Geolocator.isLocationServiceEnabled();

    // Check for valid location
    if (_latitude == null || _longitude == null || !isLocationEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text("Your location is null. Please enable location services."),
        ),
      );
      return;
    }

    // await _fetchAddress();

    // Capture image from camera
    _selectedImage = await _picker.pickImage(source: ImageSource.camera);
    // File? resizedFile = await pickAndResizeImageFromCamera();
    // XFile? xfile = resizedFile != null ? XFile(resizedFile.path) : null;
    // _selectedImage = xfile;
    setState(() {
      _isLoading = false;
    });

    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please capture an image."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final directory = await getApplicationDocumentsDirectory();
    final fileName =
        'captured_image_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final savedImagePath = '${directory.path}/$fileName';

    final imageFile = File(_selectedImage!.path);
    final savedImage = await imageFile.copy(savedImagePath);

    isFromCamera = false;

    final base64Image = await _convertImageToBase64(_selectedImage!);
    isFromCamera = false;

    // Submit attendance
    context.read<MarkAttendanceBloc>().add(
          SubmitAttendanceEvent(
            isGpsAttendance: true,
            latitude: _latitude ?? "",
            longitude: _longitude ?? "",
            address: _address ?? "",
            dateTime: _dateTime ?? "",
            remark2: "1",
            selectedImage: base64Image,
            remark: remark,
          ),
        );



    // Save to SharedPreferences
    await prefs.setString('latitude', _latitude!);
    await prefs.setString('longitude', _longitude!);
    await prefs.setString('address', _address!);
    await prefs.setString('image', base64Image);
    await prefs.setString('imagePath', savedImagePath); // Not base64 now

    if (!mounted) return;
    setState(() async {
      savedImageFile = File(await _getTemporaryFilePath(base64Image));
    });
  }


Future<File?> pickAndResizeImageFromCamera() async {
  setState(() {
    _isLoading = true;
  });

  final ImagePicker picker = ImagePicker();

  // Step 1: Pick image from camera
  final XFile? pickedFile = await picker.pickImage(source: ImageSource.camera);
  if (pickedFile == null) return null;

  // Step 2: Read bytes and decode image
  final Uint8List bytes = await pickedFile.readAsBytes();
  final img.Image? decodedImage = img.decodeImage(bytes);
  if (decodedImage == null) return null;

  // Step 3: Resize to 80x80
  final img.Image resized = img.copyResize(decodedImage, width: 200, height: 200);

  // Step 4: Save to temp file
  final Directory tempDir = await getTemporaryDirectory();
  final String path = '${tempDir.path}/resized_image_${DateTime.now().millisecondsSinceEpoch}.jpg';
  final File resizedFile = File(path);
  await resizedFile.writeAsBytes(img.encodeJpg(resized));

  return resizedFile;
}

  Future<String> _convertImageToBase64(XFile imageFile) async {
    final originalBytes = await imageFile.readAsBytes();
    final Uint8List compressedBytes = await FlutterImageCompress.compressWithList(
      originalBytes,
      quality: 50,
      minWidth: 200,
      minHeight: 200,
      format: CompressFormat.jpeg,
    );
    return base64Encode(compressedBytes);
  }

  Future<void> _refreshData() async {
    // Add your data fetching logic here
    // Example: await context.read<MarkAttendanceBloc>().add(FetchAttendanceData());
    setState(() {
      _address = _address; // Optional: show some indicator
    });

    // Simulate a delay or re-fetch your state
    await Future.delayed(const Duration(seconds: 1));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Location refreshed'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green[600],
      ),
    );
    // You can re-fetch location, time, or data
    // await _getLocation();
    // Or trigger a BLoC event
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: BlocConsumer<MarkAttendanceBloc, MarkAttendanceState>(
          listener: (context, state) {
            if (state is MarkAttendanceSuccess) {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return FutureBuilder<SharedPreferences>(
                    future: SharedPreferences.getInstance(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      final prefs = snapshot.data!;
                      final imagePath = prefs.getString('imagePath');
                      final attendance =
                          prefs.getString('AttendanceMode') ?? 'N/A';
                      final fileExists =
                          imagePath != null && File(imagePath).existsSync();
                      final savedRemark =
                          prefs.getString('offline_remark') ?? '';

                      if (kDebugMode) {
                        print("-----${state.response}");
                      }

                      return AlertDialog(
                        insetPadding: EdgeInsets.symmetric(
                          horizontal: MediaQuery.of(context).size.width * 0.08,
                          vertical: MediaQuery.of(context).size.height * 0.18,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.all(12),
                        content: SingleChildScrollView(
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.green, width: 3),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 12),
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Image with corners
                                  Stack(
                                    children: [
                                      Container(
                                        width: 80,
                                        height: 80,
                                        margin: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: Colors.transparent),
                                        ),
                                        child: fileExists
                                            ? Image.file(File(imagePath),
                                                fit: BoxFit.cover)
                                            : const Icon(Icons.person,
                                                size: 80),
                                      ),
                                      Positioned(
                                        top: 0,
                                        left: 0,
                                        child: SizedBox(
                                          width: 30,
                                          height: 30,
                                          child: CustomPaint(
                                            painter: CornerPainter(
                                                top: true, left: true),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 0,
                                        right: 0,
                                        child: SizedBox(
                                          width: 30,
                                          height: 30,
                                          child: CustomPaint(
                                            painter: CornerPainter(
                                                top: true, right: true),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 0,
                                        left: 0,
                                        child: SizedBox(
                                          width: 30,
                                          height: 30,
                                          child: CustomPaint(
                                            painter: CornerPainter(
                                                bottom: true, left: true),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 0,
                                        right: 0,
                                        child: SizedBox(
                                          width: 30,
                                          height: 30,
                                          child: CustomPaint(
                                            painter: CornerPainter(
                                                bottom: true, right: true),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  Transform.translate(
                                    offset: const Offset(0, -20),
                                    child: Image.asset(
                                     assetsImage().tickIcon,
                                      color: Colors.green,
                                      height: 40,
                                      width: 40,
                                      fit: BoxFit.contain,
                                    ),
                                  ),

                                  Transform.translate(
                                    offset: Offset(0, -20),
                                    child: Text(
                                      "Attendance Marked Successfully",
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                    ),
                                  ),

                                  Text(
                                    "${state.response}",
                                    textAlign: TextAlign.center,
                                  ),

                                  Text(
                                    "Remark: ${state.remark}",
                                    textAlign: TextAlign.center,
                                  ),

                                  Text(
                                    "Mode: $attendance",
                                    textAlign: TextAlign.center,
                                  ),

                                  const SizedBox(height: 12),

                                  ElevatedButton(
                                    onPressed: () =>
                                        Navigator.of(context).pop(),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.orange,
                                    ),
                                    child: const Text(
                                      "OK",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  )
                                ],
                              ),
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
                SnackBar(content: Text(state.error)),
              );
            }
          },
          builder: (context, state) {

            if (state is MarkAttendanceLoading) {
              return Container(
                color: Colors.white,
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              );
            } else {
              return Stack(
                children: [
                  if (_isLoading)
      const Positioned.fill(
        child: ColoredBox(
          color: Colors.black26,
          child: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ),
                  Container(
                    decoration:  BoxDecoration(
                        gradient: appColors.orangeRedHeader
                    ),
                    height: 240.h,
                  ),
                  ListView(
                    children: [
                      SizedBox(
                        height: 120.h,
                      ),
                      Card(
                        color: Colors.white,
                        margin: EdgeInsets.symmetric(
                            horizontal: 30.w, vertical: 60.h),
                        elevation: 1,
                        child: Padding(
                          padding: EdgeInsets.all(20.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                  DateFormat("d MMM, yyyy")
                                      .format(DateTime.now()),
                                  style: GoogleFonts.roboto(
                                      fontSize: 30.sp,
                                      fontWeight: FontWeight.w600)),
                              Text(DateFormat("hh:mm a").format(DateTime.now()),
                                  style: GoogleFonts.inter(
                                      fontSize: 30.sp,
                                      fontWeight: FontWeight.w600)),
                              SizedBox(height: 10.h),
                              GestureDetector(
                                onTap: showRemarkDialog,
                                child: Container(
                                  width: 130.w,
                                  height: 130.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: appColors.orangeRedHeader,
                                  ),
                                  child: Center(
                                    child: Image.asset(
                                      'assets/mark.png',
                                      height: 100,
                                      width: 100,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),


                              StreamBuilder<LocationModel>(
                            stream: LocationTracker.instance.positionStream,
                            builder: (context, snapshot) {
                              final model = snapshot.data ??
                                  (LocationTracker.instance.lastPosition != null
                                      ? LocationModel(LocationTracker.instance.lastPosition, LocationTracker.instance.lastAddress)
                                      : null);

                              if (model == null) {
                                return const CircularProgressIndicator();
                              }

                              _latitude = model.position?.latitude.toString() ?? "";
                              _longitude = model.position?.longitude.toString() ?? "";
                              _address = model.address;
                              _dateTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

                              return Column(
                                children: [
                                  Text(
                                    'Location: ${model.address}',
                                    style: const TextStyle(
                                      fontSize: 17,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Text(
                                    'Latitude: ${model.position?.latitude ?? ""}',
                                    style: const TextStyle(
                                        fontSize: 17,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    'Longitude: ${model.position?.longitude ?? ""}',
                                    style: const TextStyle(
                                        fontSize: 17,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold),
                                  ),],);
                                    },
                                  )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 40.h),
                    ],
                  ),
                  Positioned(
                    top: 10.h,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(25.w),
                      child: Column(
                        children: [
                          Row(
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
                                style: TextStyle(
                                    fontSize: 20.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                              Container(
                                decoration: const BoxDecoration(
                                    color: Colors.black26,
                                    shape: BoxShape.circle),
                                child: Badge.count(
                                  count: context
                                      .watch<AdminNotificationBloc>()
                                      .unreadNotifications,
                                  isLabelVisible: context
                                          .watch<AdminNotificationBloc>()
                                          .unreadNotifications !=
                                      0,
                                  child: GestureDetector(
                                      onTap: () {
                                        Navigator.of(context)
                                            .push(MaterialPageRoute(
                                          builder: (context) =>
                                              const AdminNotification(
                                            isFromHome: true,
                                          ),
                                        ));
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: const BoxDecoration(
                                          color: Colors.black26,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Lottie.asset(
                                          'assets/Notificationbell.json',
                                          width: 40,
                                          height: 40,
                                          repeat: true,
                                          animate: true,
                                        ),
                                      )),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "Welcome,",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(
                                width: 5.sp,
                              ),
                              Text(
                                AppConstants.employeeName ?? "employeName",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              );
            }
          },
        ),
      ),
    );
  }
}