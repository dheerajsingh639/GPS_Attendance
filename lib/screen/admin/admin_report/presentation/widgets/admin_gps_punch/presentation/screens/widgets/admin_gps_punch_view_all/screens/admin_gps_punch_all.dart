import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_punch/presentation/bloc/admin_gps_punch_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_punch/presentation/screens/widgets/admin_gps_punch_view_all/widgets/admin_gps_punch_all_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminGpsPunchAll extends StatelessWidget {
  const AdminGpsPunchAll({super.key});

  @override
  Widget build(BuildContext context) {
    final gpsContr = BlocProvider.of<AdminGpsPunchBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Gps Punch"),
      body: ListView(children: [
        SizedBox(
          height: 10.h,
        ),
        const Divider(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
                onPressed: () {
                  gpsContr.add(AdminGpsPunchDateDecrementEvent());
                },
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.grey,
                )),
            BlocBuilder<AdminGpsPunchBloc, AdminGpsPunchState>(
              builder: (context, state) {
                return Text(
                  gpsContr.tempDate.toString().substring(0, 11),
                  style: GoogleFonts.roboto(color: appColors.primaryColor),
                );
              },
            ),
            IconButton(
                onPressed: () {
                  gpsContr.add(AdminGpsPunchDateIncrementEvent());
                },
                icon: const Icon(
                  Icons.arrow_forward_ios_outlined,
                  color: Colors.grey,
                )),
          ],
        ),
        const Divider(),
        SizedBox(
          height: 10.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.h),
          child: SearchBar(
            hintText: "Search Here",
            leading: const Icon(Icons.search, color: Colors.grey),
            backgroundColor: const WidgetStatePropertyAll(Colors.white),
            elevation: const WidgetStatePropertyAll(3),
            // halka shadow
            padding: const WidgetStatePropertyAll(
              EdgeInsets.symmetric(horizontal: 16),
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30), // round look
                side: const BorderSide(
                    color: appColors.primaryColor, width: 1),
              ),
            ),
            shadowColor: const WidgetStatePropertyAll(Colors.black26),
            // soft shadow color
            overlayColor: const WidgetStatePropertyAll(
                Colors.transparent),
          ),
        ),
        SizedBox(
          height: 10.h,
        ),
        BlocConsumer<AdminGpsPunchBloc, AdminGpsPunchState>(
          listener: (context, state) {
            if (state is AdminGpsPunchGotAllErrorState) {
              AppConstants.customSnackBar(
                  ctx: context, msg: state.msg, isSuccess: false);
            } else if (state is AdminGpsPunchHandlePunchErrorState) {
              AppConstants.customSnackBar(
                  ctx: context, msg: state.msg, isSuccess: false);
            } else if (state is AdminGpsPunchApprovedPunchState) {
              AppConstants.customSnackBar(
                  ctx: context, msg: state.msg, isSuccess: true);
            } else if (state is AdminGpsPunchRejectedPunchState) {
              AppConstants.customSnackBar(
                  ctx: context, msg: state.msg, isSuccess: true);
            }
          },
          builder: (context, state) {
            if (state is AdminGpsPunchGettingAllState) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return Column(
                  children: gpsContr.gpsPunchList.isEmpty
                      ? [
                          const Center(child: Text("No Data")),
                        ]
                      : [
                          const AdminGpsPunchAllViewWidget(),
                        ]);
            }
          },
        )
      ]),
    );
  }
}
