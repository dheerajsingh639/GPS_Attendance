import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/admin/admin_device_control/presentation/bloc/admin_device_control_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/bloc/admin_photo_enroll_bloc.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminDeviceControlSearchRow extends StatelessWidget {
  const AdminDeviceControlSearchRow({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceContr = BlocProvider.of<AdminDeviceControlBloc>(context);
    BlocProvider.of<AdminPhotoEnrollBloc>(context);
    deviceContr.add(AdminDeviceControlPassDeviceListEvent(
        deviceList: BlocProvider.of<AdminPhotoEnrollBloc>(context).deviceList));

    return Column(
      children: [
        SizedBox(
          height: 20.h,
        ),
        Padding(
          padding: EdgeInsets.only(
            left: 10.h,
            right: 13.h,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: BlocBuilder<AdminDeviceControlBloc,
                        AdminDeviceControlState>(
                      builder: (context, state) {
                        return DropdownSearch.multiSelection(
                          key: deviceContr.key,
                          decoratorProps: DropDownDecoratorProps(
                              decoration: InputDecoration(
                                  prefixIcon: const Icon(
                                    Icons.search,
                                    color: Colors.grey,
                                  ),
                                  contentPadding: EdgeInsets.all(5.h),
                                  constraints: BoxConstraints(
                                      maxWidth: 100.w, maxHeight: 60.h),
                                  hintText: "Search Here",
                                  border: const OutlineInputBorder())),
                          popupProps: const PopupPropsMultiSelection.menu(
                              showSearchBox: true, fit: FlexFit.loose),
                          // enabled: deviceContr.isGotUserList,
                          onChanged: (value) {
                            deviceContr.add(
                                AdminDeviceControlDeviceSelectedForLoadDbEvent(
                                    selectedDevice: value));
                          },
                          compareFn: (item1, item2) => item1 == item2,
                          items: (filter, loadProps) {
                            ////print(deviceContr.deviceList);
                            return deviceContr.deviceList.isNotEmpty
                                ? List.generate(
                                    deviceContr.deviceList.length,
                                    (index) {
                                      final data =
                                          deviceContr.deviceList[index];
                                      return "${data["Device_Name"]}";
                                    },
                                  )
                                : const [];
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              BlocConsumer<AdminDeviceControlBloc, AdminDeviceControlState>(
                listener: (context, state) {
                  // if (state is AdminDeviceControlMenuClickedErrorState) {
                  //   AppConstants.customSnackBar(
                  //       ctx: context, msg: state.msg, isSuccess: false);
                  // } else if (state is AdminDeviceControlDbDownloadedState) {
                  //   AppConstants.customSnackBar(
                  //       ctx: context, msg: state.msg, isSuccess: true);
                  // }
                },
                builder: (context, state) {
                  return GridView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        childAspectRatio: 2.1,
                        mainAxisSpacing: 5.h,
                        crossAxisSpacing: 5.w),
                    children: List.generate(
                      deviceContr.operationList.length,
                      (index) {
                        final data = deviceContr.operationList[index];
                        return GestureDetector(
                          onTap: () => deviceContr.isSuccess ||
                                  (deviceContr.selectedDevice != null &&
                                      index == 9)
                              ? deviceContr.add(
                                  AdminDeviceControlMenuItemClickedEvent(
                                      index: index))
                              : null,
                          child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: deviceContr.isSuccess ||
                                          (deviceContr.selectedDevice != null &&
                                              index == 9)
                                      ? appColors.primaryColor
                                      : Colors.grey),
                              width: 80.w,
                              height: 40.h,
                              child: Center(
                                child:
                                    index == 1 && deviceContr.isDownloadingUser
                                        ? const CircularProgressIndicator(
                                            color: Colors.white,
                                          )
                                        : Text(
                                            textAlign: TextAlign.center,
                                            data,
                                            style: TextStyle(
                                              fontSize: 9.5.sp,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                              )),
                        );
                      },
                    ),
                  );
                  // return Column(
                  //   spacing: 10.h,
                  //   children: [
                  //     Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: List.generate(
                  //         4,
                  //         (index) {
                  //           final data = deviceContr.operationList[index];
                  //           //         return PopupMenuItem(
                  //           //           value: index,
                  //           //           child: Text(data),
                  //           //         );
                  //           return GestureDetector(
                  //             onTap: () => deviceContr.add(
                  //                 AdminDeviceControlMenuItemClickedEvent(
                  //                     index: index)),
                  //             child: Container(
                  //                 decoration: BoxDecoration(
                  //                     borderRadius: BorderRadius.circular(5),
                  //                     color: appColors.primaryColor),
                  //                 width: 80.w,
                  //                 height: 40.h,
                  //                 child: Center(
                  //                   child: Text(
                  //                     textAlign: TextAlign.center,
                  //                     data,
                  //                     style: TextStyle(
                  //                       fontSize: 11.sp,
                  //                       fontWeight: FontWeight.bold,
                  //                       color: Colors.white,
                  //                     ),
                  //                   ),
                  //                 )),
                  //           );
                  //         },
                  //       ),
                  //     ),
                  //     Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: List.generate(
                  //         4,
                  //         (index) {
                  //           final data = deviceContr.operationList[index + 4];
                  //           //         return PopupMenuItem(
                  //           //           value: index,
                  //           //           child: Text(data),
                  //           //         );
                  //           return GestureDetector(
                  //             onTap: () => deviceContr.add(
                  //                 AdminDeviceControlMenuItemClickedEvent(
                  //                     index: index + 4)),
                  //             child: Container(
                  //                 decoration: BoxDecoration(
                  //                     borderRadius: BorderRadius.circular(5),
                  //                     color: appColors.primaryColor),
                  //                 width: 80.w,
                  //                 height: 40.h,
                  //                 child: Center(
                  //                   child: Text(
                  //                     textAlign: TextAlign.center,
                  //                     data,
                  //                     style: TextStyle(
                  //                       fontSize: 11.sp,
                  //                       fontWeight: FontWeight.bold,
                  //                       color: Colors.white,
                  //                     ),
                  //                   ),
                  //                 )),
                  //           );
                  //         },
                  //       ),
                  //     ),
                  //     Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: List.generate(
                  //         2,
                  //         (index) {
                  //           final data = deviceContr.operationList[index + 8];

                  //           return GestureDetector(
                  //             onTap: () => deviceContr.add(
                  //                 AdminDeviceControlMenuItemClickedEvent(
                  //                     index: index + 8)),
                  //             child: Container(
                  //                 decoration: BoxDecoration(
                  //                     borderRadius: BorderRadius.circular(5),
                  //                     color: appColors.primaryColor),
                  //                 width: 80.w,
                  //                 height: 40.h,
                  //                 child: Center(
                  //                   child: Text(
                  //                     textAlign: TextAlign.center,
                  //                     data,
                  //                     style: TextStyle(
                  //                       fontSize: 11.sp,
                  //                       fontWeight: FontWeight.bold,
                  //                       color: Colors.white,
                  //                     ),
                  //                   ),
                  //                 )),
                  //           );
                  //         },
                  //       ),
                  //     ),
                  //   ],
                  // );
                  // return PopupMenuButton(
                  //   enabled: deviceContr.isGotUserList,
                  //   color: Colors.white,
                  //   child: Icon(
                  //     Icons.arrow_forward_ios_rounded,
                  //     color: appColors.primaryColor,
                  //     size: 35.h,
                  //   ),
                  //   onSelected: (value) {
                  //     deviceContr.add(
                  //         AdminDeviceControlMenuItemClickedEvent(index: value));
                  //   },
                  //   itemBuilder: (context) {
                  //     return List.generate(
                  //       deviceContr.operationList.length,
                  //       (index) {
                  //         final data = deviceContr.operationList[index];
                  //         return PopupMenuItem(
                  //           value: index,
                  //           child: Text(data),
                  //         );
                  //       },
                  //     );
                  //   },
                  // );
                },
              ),
              SizedBox(
                height: 0.h,
              )
            ],
          ),
        )
      ],
    );
  }
}
