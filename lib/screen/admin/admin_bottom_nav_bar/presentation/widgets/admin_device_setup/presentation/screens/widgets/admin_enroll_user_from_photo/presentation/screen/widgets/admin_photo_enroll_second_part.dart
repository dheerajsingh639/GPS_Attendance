import 'dart:convert';

import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/bloc/admin_photo_enroll_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminPhotoEnrollSecondPart extends StatelessWidget {
  const AdminPhotoEnrollSecondPart({super.key});

  @override
  Widget build(BuildContext context) {
    final photoContr = context.watch<AdminPhotoEnrollBloc>();
    return Column(
      children: [
        SizedBox(
          height: 40.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    AppConstants.customTextField(
                        hint: "User Name",
                        isReadOnly: !photoContr.isSuccess,
                        controller: photoContr.userNameController),
                    SizedBox(
                      height: 20.h,
                    ),
                    AppConstants.customTextField(
                        hint: "User ID",
                        isReadOnly: !photoContr.isSuccess,
                        isNumberOnly: true,
                        controller: photoContr.userIDController),
                    SizedBox(
                      height: 20.h,
                    ),
                    DropdownMenu(
                        width: MediaQuery.of(context).size.height > 1200
                            ? 220.w
                            : 190.w,
                        hintText: "User Type",
                        enabled: photoContr.isSuccess,
                        controller: photoContr.userTypeController,
                        dropdownMenuEntries: List.generate(
                          photoContr.userType.length,
                          (index) {
                            final data = photoContr.userType[index];
                            return DropdownMenuEntry(value: data, label: data);
                          },
                        ))
                  ],
                ),
              ),
              SizedBox(
                width: 20.w,
              ),
              Center(
                child: Center(
                  child: GestureDetector(
                    onTap: () =>
                        photoContr.add(AdminPhotoEnrollPhotoClickedEvent()),
                    child: BlocBuilder<AdminPhotoEnrollBloc,
                        AdminPhotoEnrollState>(
                      builder: (context, state) {
                        return CircleAvatar(
                          radius: 60.r,
                          backgroundImage: photoContr.imageInBase64 != null
                              ? MemoryImage(base64Decode(
                                  photoContr.imageInBase64.toString()))
                              : const AssetImage("assets/user_image.png"),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const Icon(
                                Icons.camera,
                                color: Colors.black,
                              ),
                              SizedBox(
                                height: 2.h,
                              )
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        BlocConsumer<AdminPhotoEnrollBloc, AdminPhotoEnrollState>(
          listener: (context, state) {
            if (state is AdminPhotoEnrollFieldErrorState) {
              AppConstants.customSnackBar(
                  ctx: context, msg: state.msg, isSuccess: false);
            } else if (state is AdminPhotoEnrollPhotoEnrollErrorState) {
              AppConstants.customSnackBar(
                  ctx: context, msg: state.msg, isSuccess: false);
            } else if (state is AdminPhotoEnrollPhotoEnrollSuccessState) {
              AppConstants.customSnackBar(
                  ctx: context, msg: state.msg, isSuccess: true);
            }
          },
          builder: (context, state) {
            if (state is AdminPhotoEnrollProcessingDataState) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return AppConstants.customSingleButtons(
                isEnabled: photoContr.isSuccess,
                onPressed: photoContr.isSuccess
                    ? () {
                        photoContr
                            .add(AdminPhotoEnrollProcessDataClickedEvent());
                      }
                    : null,
                hint: "Send Command",
                width: 330.w);
          },
        )
      ],
    );
  }
}
