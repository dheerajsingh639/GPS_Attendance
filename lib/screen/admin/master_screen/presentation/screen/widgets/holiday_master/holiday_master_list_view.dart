import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/holiday_master/holiday_master_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class HolidayMasterListView extends StatelessWidget {
  const HolidayMasterListView({super.key});

  @override
  Widget build(BuildContext context) {
    final holidayContr = BlocProvider.of<HolidayMasterBloc>(context);
    return Column(
      children: [
        const SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.all(0.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              BlocConsumer<HolidayMasterBloc, HolidayMasterState>(
                listener: (context, state) {},
                builder: (context, state) {
                  if (state is HolidayMasterGettingHolidayState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return holidayContr.holidayList == null ||
                          holidayContr.holidayList!.isEmpty
                      ? const Center(
                          child: Text("No Data"),
                        )
                      : ListView.separated(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            final data = holidayContr.holidayList?[index];
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 20.h),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10))),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 13.h),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Row(
                                          children: [
                                            SizedBox(
                                              width: 98.w,
                                              child: Text("Holiday Name",
                                                  style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                            ),
                                            Text(": ",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  fontWeight: FontWeight.w600,
                                                )),
                                            SizedBox(
                                              width: 160.w,
                                              child: Text(
                                                data["HolidayName"],
                                                softWrap: true,
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            SizedBox(
                                              width: 98.w,
                                              child: Text("Holiday Date",
                                                  style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                            ),
                                            Text(": ",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  fontWeight: FontWeight.w600,
                                                )),
                                            SizedBox(
                                              width: 150.w,
                                              child: Text(
                                                data["HolidayDate"].toString(),
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 15.h,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Expanded(
                                          child: ElevatedButton(
                                              onPressed: () {
                                                holidayContr.add(
                                                    HolidayMasterDeleteClickedEvent(
                                                        id: data["HolidayID"]));
                                              },
                                              style: ButtonStyle(
                                                  fixedSize:
                                                      WidgetStatePropertyAll(
                                                    Size(120.w, 40.h),
                                                  ),
                                                  backgroundColor:
                                                      const WidgetStatePropertyAll(
                                                          Colors.white),
                                                  shape: WidgetStatePropertyAll(
                                                      RoundedRectangleBorder(
                                                          side: BorderSide(
                                                              color: Colors
                                                                  .black
                                                                  .withOpacity(
                                                                      0.2)),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10)))),
                                              child: Text(
                                                'Remove',
                                                style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black),
                                              )),
                                        ),
                                        SizedBox(
                                          width: 10.h,
                                        ),
                                        Expanded(
                                          child: ElevatedButton(
                                              onPressed: () {
                                                holidayContr.add(
                                                    HolidayMasterEditClickedEvent(
                                                        data: data));
                                              },
                                              style: ButtonStyle(
                                                  fixedSize:
                                                      WidgetStatePropertyAll(
                                                    Size(120.w, 40.h),
                                                  ),
                                                  backgroundColor:
                                                      const WidgetStatePropertyAll(
                                                    appColors.primaryColor,
                                                  ),
                                                  shape: WidgetStatePropertyAll(
                                                      RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10)))),
                                              child: Text(
                                                'Edit',
                                                style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.white),
                                              )),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => SizedBox(
                                height: 10.h,
                              ),
                          itemCount: holidayContr.holidayList!.length);
                },
              )
            ],
          ),
        ),
      ],
    );
  }
}
