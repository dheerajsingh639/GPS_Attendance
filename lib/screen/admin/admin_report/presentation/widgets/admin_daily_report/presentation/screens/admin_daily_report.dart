import 'dart:io';
import 'dart:typed_data';

import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_present_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/presentation/bloc/admin_daily_reports_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/presentation/bloc/admin_daily_reports_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/presentation/bloc/admin_daily_reports_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:excel/excel.dart' as xls;
import 'dart:typed_data';

class AdminDailyReport extends StatelessWidget {
  AdminDailyReport({super.key, required this.isFromHome});

  final bool isFromHome;
  late AdminDailyReportsBloc adminDailyContr;

  @override
  Widget build(BuildContext context) {
    adminDailyContr = context.read<AdminDailyReportsBloc>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
          ctx: context,
          title: "Daily Report",
          isToHome: isFromHome,
          actions: [
            IconButton(
              icon: Icon(
                Icons.download,
                color: Colors.white,
              ),
              onPressed: () async {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text('Download Report'),
                      content: Text('Choose the format to download:'),
                      actions: [
                        TextButton(
                          onPressed: () async {
                            AdminDailyReportPdfRenderModel pdfRenderer =
                                await adminDailyContr
                                    .getAdminDailyReportPdfRenderData(
                                        adminDailyContr.tabBarDate);
                            if (!context.mounted) return;
                            final pdfBytes = await _generatePdf(pdfRenderer);
                            await _sharePdf(context, pdfBytes);
                            Navigator.of(context).pop(); // Close dialog
                          },
                          child: Text('PDF'),
                        ),
                        TextButton(
                          onPressed: () async {
                            final reportData = await adminDailyContr
                                .getAdminDailyReportPdfRenderData(
                                    adminDailyContr.tabBarDate);
                            if (!context.mounted) return;
                            final excelBytes = await generateExcel(reportData);
                            await _shareExcel(context, excelBytes);
                            Navigator.of(context).pop(); // Close dialog
                          },
                          child: Text('Excel'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ]),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.h),
        child: Column(
          children: [
            SizedBox(
              height: 20.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                    onPressed: () {
                      adminDailyContr
                          .add(AdminDailyReportsDateDecrementEvent());
                    },
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.grey,
                    )),
                BlocBuilder<AdminDailyReportsBloc, AdminDailyReportsState>(
                  builder: (context, state) {
                    return Text(
                      DateFormat("EEE - d - MMMM ")
                          .format(adminDailyContr.tabBarDate),
                      style: GoogleFonts.roboto(
                          color: appColors.primaryColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 14.h),
                    );
                  },
                ),
                IconButton(
                    onPressed: () {
                      adminDailyContr
                          .add(AdminDailyReportsDateIncrementEvent());
                    },
                    icon: const Icon(
                      Icons.arrow_forward_ios_outlined,
                      color: Colors.grey,
                    )),
              ],
            ),
            SizedBox(
              height: 20.h,
            ),
            Material(
              elevation: 5,
              borderRadius: const BorderRadius.all(Radius.circular(25)),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 10.h),
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(25))),
                    child: BlocConsumer<AdminDailyReportsBloc,
                        AdminDailyReportsState>(
                      listener: (context, state) {
                        if (state is GotAdminDailyReportsErrorState) {
                          AppConstants.customSnackBar(
                              ctx: context, msg: state.msg, isSuccess: false);
                        }
                      },
                      builder: (context, state) {
                        return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(
                              adminDailyContr.tabBarTitle.length,
                              (index) => SizedBox(
                                width: 100.w,
                                child: TextButton(
                                    onPressed: () {
                                      adminDailyContr.add(
                                          AdminDailyReportTabIndexChangedEvent(
                                              index: index));
                                    },
                                    style: ButtonStyle(
                                        backgroundColor:
                                            adminDailyContr.tabBarIndex == index
                                                ? const WidgetStatePropertyAll(
                                                    appColors.primaryColor)
                                                : const WidgetStatePropertyAll(
                                                    Colors.transparent)),
                                    child: Text(
                                      adminDailyContr.tabBarTitle[index],
                                      style: GoogleFonts.roboto(
                                          color: adminDailyContr.tabBarIndex ==
                                                  index
                                              ? Colors.white
                                              : Colors.black,
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.w500),
                                    )),
                              ),
                            ));
                      },
                    )),
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              child: SearchBar(
                controller: adminDailyContr.searchController,
                hintText: "Search Here",
                leading: const Icon(Icons.search, color: Colors.grey),
                onChanged: (value) {
                  adminDailyContr.add(AdminDailyReportSearchEvent());
                },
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
                    Colors.transparent), // tap pe no highlight
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            Expanded(
              child: BlocBuilder<AdminDailyReportsBloc, AdminDailyReportsState>(
                builder: (context, state) {
                  if (state is LoadingAdminDailyPresentState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return adminDailyContr.reportList.isNotEmpty
                      ? ListView.separated(
                          separatorBuilder: (context, index) => SizedBox(
                                height: 10.h,
                              ),
                          itemCount: adminDailyContr.reportList.length,
                          itemBuilder: (context, index) {
                            final data = adminDailyContr.reportList[index];
                            return Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: 15.w, vertical: 8.h),
                              // horizontal & vertical margin बड़ा किया
                              decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(12)),
                                border: Border.all(
                                    color: Colors.grey.withOpacity(0.7)),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20.w, vertical: 15.h),
                                // अंदर padding बड़ा किया
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 120.w,
                                          child: Text(
                                            "Employee Code",
                                            style: GoogleFonts.roboto(
                                              fontSize: 14.sp, // font बड़ा
                                              color:
                                                  Colors.black.withOpacity(0.6),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          ": ",
                                          style: GoogleFonts.roboto(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600),
                                        ),
                                        Expanded(
                                          child: Text(
                                            data.employeeCode,
                                            style: GoogleFonts.roboto(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w700),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8.h),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 120.w,
                                          child: Text(
                                            "Employee Name",
                                            style: GoogleFonts.roboto(
                                              fontSize: 14.sp,
                                              color:
                                                  Colors.black.withOpacity(0.6),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        Text(": ",
                                            style: GoogleFonts.roboto(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w600)),
                                        Expanded(
                                          child: Text(
                                            data.employeeName,
                                            style: GoogleFonts.roboto(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w700),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8.h),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 120.w,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text("Check In",
                                                  style: GoogleFonts.roboto(
                                                      fontSize: 14.sp,
                                                      color: Colors.black
                                                          .withOpacity(0.6),
                                                      fontWeight:
                                                          FontWeight.w600)),
                                              SizedBox(height: 5.h),
                                              Text("Check Out",
                                                  style: GoogleFonts.roboto(
                                                      fontSize: 14.sp,
                                                      color: Colors.black
                                                          .withOpacity(0.6),
                                                      fontWeight:
                                                          FontWeight.w600)),
                                              SizedBox(height: 5.h),
                                              Text(
                                                  adminDailyContr.tabBarIndex ==
                                                          3
                                                      ? "Late Hours"
                                                      : "Hours worked",
                                                  style: GoogleFonts.roboto(
                                                      fontSize: 14.sp,
                                                      color: Colors.black
                                                          .withOpacity(0.6),
                                                      fontWeight:
                                                          FontWeight.w600)),
                                              SizedBox(height: 5.h),
                                              Text("Status",
                                                  style: GoogleFonts.roboto(
                                                      fontSize: 14.sp,
                                                      color: Colors.black
                                                          .withOpacity(0.6),
                                                      fontWeight:
                                                          FontWeight.w600)),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(": ${data.inTime.toString()}",
                                                style: GoogleFonts.roboto(
                                                    fontSize: 14.sp,
                                                    fontWeight:
                                                        FontWeight.w700)),
                                            SizedBox(height: 5.h),
                                            Text(": ${data.outTime.toString()}",
                                                style: GoogleFonts.roboto(
                                                    fontSize: 14.sp,
                                                    fontWeight:
                                                        FontWeight.w700)),
                                            SizedBox(height: 5.h),
                                            Text(
                                              ": ${data.hoursWorks.toString()}${data.hoursWorks != null && data.hoursWorks != "" ? " Hours" : ""}",
                                              style: GoogleFonts.roboto(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w700),
                                            ),
                                            SizedBox(height: 5.h),
                                            Text(
                                                ": ${data.status != null ? data.status.toString() : ""}",
                                                style: GoogleFonts.roboto(
                                                    fontSize: 14.sp,
                                                    fontWeight:
                                                        FontWeight.w700)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          })
                      : const Row(
                          children: [
                            Expanded(
                              child: Center(
                                child: Text("No Data"),
                              ),
                            ),
                          ],
                        );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<Uint8List> generateExcel(
      AdminDailyReportPdfRenderModel reportData) async {
    final excel = xls.Excel.createExcel();

    void fillSheet(String sheetName, List<AdminDailyPresentModal> data) {
      final xls.Sheet sheet = excel[sheetName];

      // Header
      sheet.appendRow([
        xls.TextCellValue('Emp Code'),
        xls.TextCellValue('Emp Name'),
        xls.TextCellValue('In'),
        xls.TextCellValue('Out'),
        xls.TextCellValue('Hours'),
        xls.TextCellValue('Status')
      ]);

      // Rows
      for (var employee in data) {
        sheet.appendRow([
          xls.TextCellValue(employee.employeeCode ?? ''),
          xls.TextCellValue(employee.employeeName ?? ''),
          xls.TextCellValue(employee.inTime ?? 'N/A'),
          xls.TextCellValue(employee.outTime ?? 'N/A'),
          xls.TextCellValue(employee.hoursWorks ?? 'N/A'),
          xls.TextCellValue(employee.status ?? 'N/A'),
        ]);
      }
    }

    if (reportData.presentList.isNotEmpty) {
      fillSheet("Present", reportData.presentList);
    }

    if (reportData.absentList.isNotEmpty) {
      fillSheet("Absent", reportData.absentList);
    }

    if (reportData.lateList.isNotEmpty) {
      fillSheet("Late", reportData.lateList);
    }

    // Remove default "Sheet1" if unused
    if (excel.tables.containsKey("Sheet1") &&
        excel.tables["Sheet1"]!.rows.isEmpty) {
      excel.delete("Sheet1");
    }

    final Uint8List fileBytes = Uint8List.fromList(excel.encode()!);
    return fileBytes;
  }

  Future<Uint8List> _generatePdf(
      AdminDailyReportPdfRenderModel reportData) async {
    final pdf = pw.Document();
    final String assetPath = assetsImage().authLogoImageOtherDomain;

    final ByteData bytes = await rootBundle.load(assetPath);
    final Uint8List imageBytes = bytes.buffer.asUint8List();
    final image = pw.MemoryImage(imageBytes);

    // Function to build each employee's row with simplified layout
    pw.Widget buildEmployeeSection(
        String title, List<AdminDailyPresentModal> employees) {
      return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(title,
              style:
                  pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 10),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                  child: pw.Text('Emp Code',
                      style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child: pw.Text('Emp Name',
                      style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child:
                      pw.Text('In}', style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child:
                      pw.Text('Out}', style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child: pw.Text('Hours',
                      style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child: pw.Text('Status',
                      style: const pw.TextStyle(fontSize: 12))),
            ],
          ),
          ...employees
              .map((employee) => pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Expanded(
                          child: pw.Text('${employee.employeeCode}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.employeeName}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.inTime ?? "N/A"}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.outTime ?? "N/A"}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.hoursWorks ?? "N/A"}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.status ?? "N/A"}',
                              style: const pw.TextStyle(fontSize: 12))),
                    ],
                  ))
              .toList(),
          pw.SizedBox(height: 20),
        ],
      );
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) => [
          pw.Center(
            child: pw.Image(image, width: 100, height: 100),
          ),
          pw.SizedBox(height: 10),
          pw.Center(
            child: pw.Text('Realtime Biometrics',
                style:
                    pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
          ),
          pw.SizedBox(height: 10),
          pw.Center(
            child: pw.Text(
                'Daily Report - ${reportData.reportDate.day}-${reportData.reportDate.month}-${reportData.reportDate.year}',
                style: pw.TextStyle(fontSize: 18)),
          ),
          pw.SizedBox(height: 20),
          if (reportData.presentList.isNotEmpty)
            buildEmployeeSection("Present", reportData.presentList),
          if (reportData.absentList.isNotEmpty)
            buildEmployeeSection("Absent", reportData.absentList),
          if (reportData.lateList.isNotEmpty)
            buildEmployeeSection("Late", reportData.lateList),
        ],
      ),
    );

    return pdf.save();
  }

  Future<void> _sharePdf(BuildContext context, Uint8List pdfBytes) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/${'daily_report'}.pdf';
      final file = File(filePath);
      await file.writeAsBytes(pdfBytes);
      final XFile xFile = XFile(filePath);
      final box = context.findRenderObject() as RenderBox?;
      await Share.shareXFiles([xFile],
          text: 'Measurements',
          subject: 'Measurements',
          sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size);
    } catch (e) {
      print('Error sharing PDF: $e');
    }
  }

  Future<void> _shareExcel(BuildContext context, Uint8List pdfBytes) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/${'daily_report'}.xlsx';
      final file = File(filePath);
      await file.writeAsBytes(pdfBytes);
      final XFile xFile = XFile(filePath);
      final box = context.findRenderObject() as RenderBox?;
      await Share.shareXFiles([xFile],
          text: 'Measurements',
          subject: 'Measurements',
          sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size);
    } catch (e) {
      print('Error sharing PDF: $e');
    }
  }

  Future<void> share(BuildContext context) async {
    // final box = context.findRenderObject() as RenderBox?;

    // await Share.share(
    //   formatMeasurements(widget.measurements!),
    //   subject: "${widget.clientDetails} Measurements:",
    //   sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
    // );
  }
}
