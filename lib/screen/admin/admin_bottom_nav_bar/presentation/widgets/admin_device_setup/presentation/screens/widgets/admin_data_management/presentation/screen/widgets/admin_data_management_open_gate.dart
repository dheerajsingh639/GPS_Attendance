import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/bloc/admin_data_management_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDataManagementOpenGate extends StatelessWidget {
  const AdminDataManagementOpenGate({super.key});

  @override
  Widget build(BuildContext context) {
    final dataContr = BlocProvider.of<AdminDataManagementBloc>(context);

    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (dataContr.isSuccess) {
            dataContr.add(AdminDataManagementOpenGateEvent());
          }
        },
        child: Container(
          height: 50.h,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          // width: 170.w,
          decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10.r)),
          child: Center(
            child:
                BlocConsumer<AdminDataManagementBloc, AdminDataManagementState>(
              listener: (context, state) {
                if (state is AdminDataManagementOpenGateErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state is AdminDataManagementOpenGateSuccessState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: true);
                }
              },
              builder: (context, state) {
                if (state is AdminDataManagementOpeningGateState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return Text(
                  "Open Gate",
                  style: GoogleFonts.roboto(),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
