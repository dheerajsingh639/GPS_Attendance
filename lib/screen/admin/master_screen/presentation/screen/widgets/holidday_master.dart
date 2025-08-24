import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/holiday_master/holiday_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/holiday_master/holiday_master_add_widget.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/holiday_master/holiday_master_button.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/holiday_master/holiday_master_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HolidayMasterScreen extends StatelessWidget {
  const HolidayMasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Holiday Master"),
      body: ListView(
        controller:
            BlocProvider.of<HolidayMasterBloc>(context).scrollController,
        children: const [
          HolidayMasterAddWidget(),
          HolidayMasterButton(),
          HolidayMasterListView()
        ],
      ),
    );
  }
}
