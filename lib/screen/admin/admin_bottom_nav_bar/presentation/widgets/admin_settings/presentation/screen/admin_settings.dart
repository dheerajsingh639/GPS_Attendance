import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/bloc/admin_settings_bloc.dart';
import 'package:biometrics/screen/authentication/login_screen/presentation/screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AdminSettings extends StatelessWidget {
  const AdminSettings({super.key});

  Future<String> _getAppVersion() async {
    final info = await PackageInfo.fromPlatform();
    return '${info.version}+${info.buildNumber}';
  }

  @override
  Widget build(BuildContext context) {
    final settingContr = BlocProvider.of<AdminSettingsBloc>(context);

    final now = DateTime.now();
    // target date: May 1, 2025
    final hideUntil = DateTime(2025, 7, 15);
    // if today is before May 1, filter out “Manage Subscription”
    final showSubscription =
        now.isAfter(hideUntil) || now.isAtSameMomentAs(hideUntil);

    final items = showSubscription
        ? settingContr.settingItems
        : settingContr.settingItems
            .where((m) => m.keys.first != "Manage Subscription")
            .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppConstants.bottomAppBar(
        ctx: context,
        title: "Settings",
      ),
      body: ListView(
        physics: NeverScrollableScrollPhysics(),
        children: [
          BlocConsumer<AdminSettingsBloc, AdminSettingsState>(
            listener: (context, state) {
              if (state is AdminSettingsPayClickedState) {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    content: const Text(
                        "Are you Sure to Redirect in to the Payment Page ?"),
                    actions: [
                      TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text(
                            "No",
                            style: GoogleFonts.roboto(color: Colors.red),
                          )),
                      TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            settingContr.add(AdminSettingsPayRedirectEvent());
                          },
                          child: Text(
                            "Yes",
                            style: GoogleFonts.roboto(color: Colors.green),
                          )),
                    ],
                  ),
                );
              }
            },
            builder: (context, state) {
              String currentDate = '16-07-2025';
              return Container(
                  padding: EdgeInsets.all(20.h),
                  child: Column(
                    children: [
                      ...List.generate(items.length, (idx) {
                        final title = items[idx].keys.first;
                        final icon = items[idx][title]!;

                        return Container(
                            margin: EdgeInsets.only(bottom: 10.h),
                            decoration: BoxDecoration(
                                border: Border.all(color: Colors.black12),
                                borderRadius: BorderRadius.circular(10)),
                            child: ListTile(
                              leading: Image.asset(
                                icon,
                                width: 35,
                                height: 35,
                              ),
                              title: Text(
                                title,
                                style: GoogleFonts.roboto(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14.sp,
                                ),
                              ),
                              onTap: () {
                                switch (title) {
                                  case "Change Password":
                                  case "Help/Support":
                                  case "Team Attendance":
                                    final orig = settingContr.settingItems
                                        .indexWhere(
                                            (m) => m.keys.first == title);
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (_) =>
                                          settingContr.settingsPages[orig],
                                    ));
                                    break;

                                  case "Manage Subscription":
                                    settingContr
                                        .add(AdminSettingsPayClickedEvent());
                                    break;

                                  case "Privacy Policy":
                                    settingContr.add(
                                        AdminSettingsContactByPrivacyClickedEvent());
                                    break;

                                  case "Logout":
                                    settingContr
                                        .add(AdminSettingsLogoutClickedEvent());
                                    Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => const LoginScreen()),
                                      (route) => false,
                                    );
                                    break;
                                }
                              },
                            ));
                      }),
                      SizedBox(
                        height: 230.h,
                      ),
                      // Add version info using FutureBuilder
                      FutureBuilder<String>(
                        future: _getAppVersion(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const CircularProgressIndicator();
                          } else if (snapshot.hasError) {
                            return const Text('Failed to load app version');
                          } else {
                            // return Text('App Version: ${snapshot.data}',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),);
                            return Text(
                              'App Version: 1.1.2 $currentDate',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: appColors.primaryColor),
                            );
                          }
                        },
                      ),
                    ],
                  ));
            },
          ),
        ],
      ),
    );
  }
}
