import 'package:biometrics/screen/admin/admin_notification/presentation/bloc/admin_notification_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/presenation/screen/attendance_screen.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/screen/home_screen.dart';
import 'package:biometrics/screen/employee/presentation/screen/settingScreen/presentation/screen/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../global/colors.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    AttendanceCalendar(),
    SettingsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    BlocProvider.of<AdminNotificationBloc>(context)
        .add(AdminNotificationGetAllNotificationEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: appColors.orangeRed,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 6.0,
              offset: const Offset(0, -1),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          // Gradient dikhane ke liye transparent background
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today),
              label: 'Attendance',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          selectedLabelStyle:
          TextStyle(fontWeight: FontWeight.w900, color: Colors.white),
          unselectedLabelStyle: TextStyle(
              fontWeight: FontWeight.w700, color: Colors.orangeAccent),
          type: BottomNavigationBarType.fixed,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}
