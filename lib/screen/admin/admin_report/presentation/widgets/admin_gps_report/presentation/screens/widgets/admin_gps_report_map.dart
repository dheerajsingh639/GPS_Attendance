import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_state.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/screens/widgets/admin_gps_report_map_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AdminGpsReportMap extends StatelessWidget {
  const AdminGpsReportMap({super.key});

  @override
  Widget build(BuildContext context) {
    final adminGpsContr = context.read<AdminGpsReportBloc>();
    return Scaffold(
      appBar: AppConstants.customAppBar(ctx: context, title: "Route"),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<AdminGpsReportBloc, AdminGpsReportState>(
              listener: (context, state) {
                if (state is AdminGpsReportGetRouteErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state is AdminGpsReportPolyLineErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                }
              },
              builder: (context, state) {
                return GoogleMap(
                  onMapCreated: adminGpsContr.onMapCreated,
                  initialCameraPosition: CameraPosition(
                    target: adminGpsContr.center,
                    zoom: adminGpsContr.zoom,
                  ),
                  markers: Set.from(adminGpsContr.markersList),
                  polylines: Set.from(adminGpsContr.polyline),
                );
              },
            ),
          ),
          const AdminGpsReportMapDetail()
        ],
      ),
    );
  }
}
