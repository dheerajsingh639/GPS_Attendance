import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/data/model/admin_change_password_model.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/data/repository/admin_settings_api.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_change_password/presentation/screen/admin_change_password.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_help_support/presentation/screens/admin_help_and_support.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_team_attendance/presentation/screens/admin_team_attendance.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

part 'admin_settings_event.dart';

part 'admin_settings_state.dart';

class AdminSettingsBloc extends Bloc<AdminSettingsEvent, AdminSettingsState> {
  AdminSettingsBloc() : super(AdminSettingsInitialState()) {
    on<AdminSettingsContactByEmailClickedEvent>((event, emit) async {
      try {
        await launchEmailUrl();
      } catch (e) {
        emit(AdminSettingsLunchUrlErrorState(msg: e.toString()));
      }
    });
    on<AdminSettingsContactByPhoneClickedEvent>((event, emit) async {
      try {
        await launchPhoneUrl();
      } catch (e) {
        emit(AdminSettingsLunchUrlErrorState(msg: e.toString()));
      }
    });
    on<AdminSettingsContactByPrivacyClickedEvent>((event, emit) async {
      try {
        await launchPrivacyUrl();
      } catch (e) {
        emit(AdminSettingsLunchUrlErrorState(msg: e.toString()));
      }
    });
    on<AdminSettingsPayClickedEvent>(
        (event, emit) => emit(AdminSettingsPayClickedState()));

    on<AdminSettingsPayRedirectEvent>((event, emit) async {
      await launchPayUrl();
    });
    on<AdminSettingsLogoutClickedEvent>((event, emit) async {
      AppConstants.setEmployeeSharedPreferencesLogout();
      await AdminSettingsApi.logout();
    });

    on<AdminSettingsChangePasswordClickedEvent>((event, emit) async {
      final validation = checkFields();
      if (validation != "Success") {
        emit(AdminSettingsFieldErrorState(msg: validation));
        return;
      }

      emit(AdminSettingsChangingState());

      final obj = AdminChangePasswordModel(
        loginName: AppConstants.employeeLoginName ?? "",
        userName: AppConstants.employeeCode ?? "",
        employeeName: AppConstants.employeeName ?? "",
        oldPassword: oldPasswordController.text.trim(),
        newPassword: newPasswordController.text.trim(),
        userType: AppConstants.userType ?? "",
      );

      final result = await AdminSettingsApi.changePassword(obj);

      if (result is String) {
        emit(AdminSettingsChangeErrorState(msg: result));
      } else {
        emit(AdminSettingsChangeSuccessState());
        add(AdminSettingsLogoutClickedEvent());

        oldPasswordController.clear();
        newPasswordController.clear();
      }
    });
  }

  ////// variables //////
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();

  List<Map<String, String>> settingItems = [
    {"Change Password": assetsImage().lockIcon},
    {"Help/Support": assetsImage().helpSupportIcon},
    {"Team Attendance": assetsImage().masterIcon},
    {"Manage Subscription": assetsImage().subscriptionManageIcon},
    {"Privacy Policy": assetsImage().privacyPolicyIcon},
    {"Logout": assetsImage().lockIcon},
  ];

  List<dynamic> settingsPages = [
    const AdminChangePassword(),
    const AdminHelpAndSupport(),
    // null,
    const AdminTeamAttendance(
      isBackNeeded: true,
    ),
    null,
    null,
  ];

  ///// functions ///////
  String checkFields() {
    if (oldPasswordController.text.trim().isEmpty) {
      return "Please Enter the old Password";
    } else if (newPasswordController.text.trim().isEmpty) {
      return "Please Enter the New Password";
    } else {
      return "Success";
    }
  }

  Future<void> launchEmailUrl() async {
    final Uri url =
        Uri(scheme: "mailto", path: "helpline@realtimebiometrics.com");
    if (await launchUrl(url)) {
      ////print("Launched $url");
    } else if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> launchPhoneUrl() async {
    final Uri url = Uri(scheme: "tel", path: "+918860606565");
    if (await launchUrl(url)) {
      ////print("Launched $url");
    } else if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> launchPrivacyUrl() async {
    final Uri url = Uri.parse("${ApiConstants.baseImageUrl}privacypolicy.html");
    if (await launchUrl(url)) {
      ////print("Launched $url");
    } else if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> launchPayUrl() async {
    final Uri url = Uri.parse(
        "${ApiConstants.baseImageUrl}RssPayment.aspx?Tranid=1&loginname=${AppConstants.employeeLoginName}");
    if (await launchUrl(url)) {
      ////print("Launched $url");
    } else if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }
}
