import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_notification/presentation/bloc/admin_notification_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../global/colors.dart';

class AdminNotification extends StatelessWidget {
  const AdminNotification({super.key, required this.isFromHome});

  final bool isFromHome;

  @override
  Widget build(BuildContext context) {
    final notifiContr = BlocProvider.of<AdminNotificationBloc>(context);
    notifiContr.add(AdminNotificationGetAllNotificationEvent());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
          ctx: context,
          isToHome: isFromHome,
          title: "Notification",
          actions: [
            IconButton(
                onPressed: () {
                  if (notifiContr.notificationList.isNotEmpty) {
                    notifiContr
                        .add(AdminNotificationDeleteAllNotificationEvent());
                  }
                },
                icon: Icon(
                  Icons.delete,
                  size: 23.sp,
                  color: Colors.white,
                ))
          ]),
      body: BlocConsumer<AdminNotificationBloc, AdminNotificationState>(
        builder: (context, state) {
          final sortedList = [...notifiContr.notificationList];
          final dateFormat = DateFormat("dd-MM-yyyy HH:mm:ss");

          sortedList.sort((a, b) =>
              dateFormat.parse(b.date).compareTo(dateFormat.parse(a.date)));

          return ListView(
            children: sortedList.isEmpty
                ? [
                 Center(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height * 0.4, // 40% from top
                  ),
                  child: Text(
                    "No Data",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              )
                  ]
                : List.generate(
                    sortedList.length,
                    (index) {
                      final data = sortedList[index];
                      print(
                          "Notification Data: ${data.title}, ${data.subTitle}, ${data.date}, isRead: ${data.isRead}");

                      return Column(
                        children: [
                          SizedBox(height: 10.h),
                          Card(
                            color:
                                index.isEven ? Colors.orange[50] : Colors.white,
                            elevation: 2,
                            margin: EdgeInsets.symmetric(
                                horizontal: 10.w, vertical: 5.h),
                            child: ListTile(
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16.w, vertical: 10.h),
                              onTap: () {
                                if (!data.isRead) {
                                  notifiContr.add(
                                    AdminNotificationUpdateNotificationEvent(
                                        message: data),
                                  );
                                }
                              },
                              title: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Transform.translate(
                                    offset: Offset(0, -9.h), // Move upward
                                    child: Text(
                                      data.title,
                                      style: GoogleFonts.roboto(
                                        fontWeight: FontWeight.bold,
                                        color: index.isEven
                                            ? Colors.black
                                            : appColors.primaryColor,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                  ),
                                  if (!data.isRead)
                                    Icon(
                                      Icons.circle,
                                      size: 10.sp,
                                      color: Colors.orange,
                                    ),
                                ],
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 8.h),
                                  Transform.translate(
                                    offset: Offset(0, 5.h), // Move upward
                                    child: Text(
                                      data.subTitle,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: index.isEven
                                            ? Colors.black
                                            : Colors.orange[
                                                800], // Alternating colors
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ),
                                  // SizedBox(height: 5.h),
                                  // Align(
                                  //   alignment: Alignment.centerRight,
                                  //   child: Text(
                                  //     data.date,
                                  //     style: GoogleFonts.roboto(
                                  //       fontWeight: FontWeight.bold,
                                  //       fontSize: 10.sp,
                                  //       color: Colors.grey,
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          );
        },
        listener: (context, state) {},
      ),
    );
  }
}
