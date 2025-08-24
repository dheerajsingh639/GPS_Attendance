import 'dart:io';
import 'dart:typed_data';

import 'package:biometrics/global/constants.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/data/model/admin_salary_report_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/presentation/bloc/admin_salary_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/presentation/bloc/admin_salary_report_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/presentation/bloc/admin_salary_report_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:share_plus/share_plus.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:excel/excel.dart' as xls;

import '../../../../../../../../../global/colors.dart';

class AdminSalaryReportAll extends StatefulWidget {
  const AdminSalaryReportAll({super.key});

  @override
  State<AdminSalaryReportAll> createState() => _AdminSalaryReportAllState();
}

class _AdminSalaryReportAllState extends State<AdminSalaryReportAll> {
  late AdminSalaryReportBloc adminSalaryContr;

  @override
  void initState() {
    super.initState();
    // You can access context safely in initState via addPostFrameCallback if needed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      adminSalaryContr = BlocProvider.of<AdminSalaryReportBloc>(context);
      // Optionally perform any action here
    });
  }

  @override
  Widget build(BuildContext context) {
    adminSalaryContr = BlocProvider.of<AdminSalaryReportBloc>(
        context); // still accessible here
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
        ctx: context,
        title: "Salary Report",
        actions: [
          IconButton(
            icon: Icon(Icons.download, color: Colors.white),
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
                          if (!context.mounted) return;
                          final pdfBytes = await _generatePdf();
                          await _sharePdf(context, pdfBytes);
                          Navigator.of(context).pop(); // Close dialog
                        },
                        child: Text('PDF'),
                      ),
                      TextButton(
                        onPressed: () async {
                          if (!context.mounted) return;
                          final excelBytes = await generateExcel();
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
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.h),
        child: Column(
          children: [
            SizedBox(
              height: 10.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                    onPressed: () {
                      adminSalaryContr
                          .add(AdminSalaryReportMonthDecrementEvent());
                    },
                    icon: const Icon(Icons.arrow_back_ios_new)),
                BlocBuilder<AdminSalaryReportBloc, AdminSalaryReportState>(
                  builder: (context, state) {
                    return Text(
                      adminSalaryContr.selectedMonth!,
                      style: GoogleFonts.roboto(
                          fontWeight: FontWeight.w500, fontSize: 14.h),
                    );
                  },
                ),
                IconButton(
                    onPressed: () {
                      adminSalaryContr
                          .add(AdminSalaryReportMonthIncrementEvent());
                    },
                    icon: const Icon(Icons.arrow_forward_ios_outlined)),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            SearchBar(
              leading: const Icon(Icons.search, color: Colors.grey),
              hintText: "Search Here",
              onChanged: (value) {
                adminSalaryContr.add(AdminSalaryReportSearchEvent());
              },
              controller: adminSalaryContr.searchController,
              backgroundColor: const WidgetStatePropertyAll(Colors.white),
              elevation: const WidgetStatePropertyAll(3),
              // halka shadow
              padding: const WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 16),
              ),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30), // round look
                  side:
                      const BorderSide(color: appColors.primaryColor, width: 1),
                ),
              ),
              shadowColor: const WidgetStatePropertyAll(Colors.black26),
              // soft shadow color
              overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            ),
            SizedBox(
              height: 10.h,
            ),
            Expanded(
              child: BlocBuilder<AdminSalaryReportBloc, AdminSalaryReportState>(
                builder: (context, state) {
                  if (state is LoadingAdminSalaryReportState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return adminSalaryContr.reportList.isEmpty
                      ? const Center(
                          child: Text("No data"),
                        )
                      : ListView.separated(
                          separatorBuilder: (context, index) => SizedBox(
                                height: 10.h,
                              ),
                          itemCount: adminSalaryContr.reportList.length,
                          itemBuilder: (context, index) {
                            final data = adminSalaryContr.reportList[index];
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 10.h),
                              decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(05)),
                                  border: Border.all(color: Colors.grey)),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.h),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 15.h,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Employee Code",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(" : ",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            )),
                                        Expanded(
                                          child: Text(data.employeeCode,
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w700,
                                              )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Employee Name",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(" : ",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            )),
                                        Expanded(
                                            child: Text(
                                          data.employeeName,
                                          style: GoogleFonts.roboto(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        )),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Absent",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(" : ",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            )),
                                        Expanded(
                                          child:
                                              Text(" ${data.absent.toString()}",
                                                  style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w700,
                                                  )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Present",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(" :",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            )),
                                        Expanded(
                                          child: Text(data.present.toString(),
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w700,
                                              )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Salary",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(" :",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            )),
                                        Expanded(
                                          child: Text(data.salary.toString(),
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w700,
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
                          });
                  // ListView.separated(
                  // separatorBuilder: (context, index) => SizedBox(
                  //       height: 10.h,
                  //     ),
                  // itemCount: 8,
                  // itemBuilder: (context, index) {
                  //   // final data = adminSalaryContr.reportList[index];
                  //   return Container(
                  //     margin: EdgeInsets.symmetric(horizontal: 10.h),
                  //     decoration: BoxDecoration(
                  //         borderRadius: const BorderRadius.all(
                  //             Radius.circular(05)),
                  //         border: Border.all(color: Colors.grey)),
                  //     child: Padding(
                  //       padding: EdgeInsets.symmetric(horizontal: 15.h),
                  //       child: SingleChildScrollView(
                  //         scrollDirection: Axis.horizontal,
                  //         child: Column(
                  //           children: [
                  //             SizedBox(
                  //               height: 15.h,
                  //             ),
                  //             Row(
                  //               mainAxisAlignment:
                  //                   MainAxisAlignment.start,
                  //               children: [
                  //                 Column(
                  //                   crossAxisAlignment:
                  //                       CrossAxisAlignment.start,
                  //                   children: [
                  //                     Text("Employee Code ",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           color: Colors.black
                  //                               .withOpacity(0.5),
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                     Text("Present",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           color: Colors.black
                  //                               .withOpacity(0.5),
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                     Text("Leave, WO, HLD",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           color: Colors.black
                  //                               .withOpacity(0.5),
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                   ],
                  //                 ),
                  //                 SizedBox(
                  //                   width: 20.h,
                  //                 ),
                  //                 Column(
                  //                   crossAxisAlignment:
                  //                       CrossAxisAlignment.start,
                  //                   children: [
                  //                     Text("data.employeeCode",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                     Text("data.present.toString()",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                     Text("data.status.toString()",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                   ],
                  //                 ),
                  //                 SizedBox(
                  //                   width: 30.h,
                  //                 ),
                  //                 Column(
                  //                   crossAxisAlignment:
                  //                       CrossAxisAlignment.start,
                  //                   children: [
                  //                     Text("Employee Name",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           color: Colors.black
                  //                               .withOpacity(0.5),
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                     Text("Absents",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           color: Colors.black
                  //                               .withOpacity(0.5),
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                     Text("Salary",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           color: Colors.black
                  //                               .withOpacity(0.5),
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                   ],
                  //                 ),
                  //                 SizedBox(
                  //                   width: 20.h,
                  //                 ),
                  //                 Column(
                  //                   crossAxisAlignment:
                  //                       CrossAxisAlignment.start,
                  //                   children: [
                  //                     Text("data.employeeName",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                     Text("data.absent.toString()",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                     Text("data.salary.toString()",
                  //                         style: GoogleFonts.roboto(
                  //                           fontSize: 12.sp,
                  //                           fontWeight: FontWeight.w600,
                  //                         )),
                  //                   ],
                  //                 )
                  //               ],
                  //             ),
                  //             SizedBox(
                  //               height: 10.h,
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //   );
                  // });
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<Uint8List> generateExcel() async {
    final excel = xls.Excel.createExcel();

    void fillSheet(String sheetName, List<AdminSalaryReportModal> data) {
      final xls.Sheet sheet = excel[sheetName];

// Title/Header row at the top
      sheet.appendRow([
        xls.TextCellValue(
            'Employee Monthly Report - ${adminSalaryContr.selectedMonth}'),
      ]);
      // Empty row for spacing
      sheet.appendRow([]);

      // Header
      sheet.appendRow([
        xls.TextCellValue('Emp Code'),
        xls.TextCellValue('Emp Name'),
        xls.TextCellValue('Present'),
        xls.TextCellValue('Absent'),
        xls.TextCellValue('Salary'),
        xls.TextCellValue('Status')
      ]);

      // Rows
      for (var employee in data) {
        sheet.appendRow([
          xls.TextCellValue(employee.employeeCode ?? ''),
          xls.TextCellValue(employee.employeeName ?? ''),
          xls.TextCellValue(employee.present ?? ''),
          xls.TextCellValue(employee.absent ?? ''),
          xls.TextCellValue(employee.salary ?? ''),
          xls.TextCellValue(employee.status ?? ''),
        ]);
      }
    }

    if (adminSalaryContr.reportList.isNotEmpty) {
      fillSheet("emp", adminSalaryContr.reportList);
    }

    // Remove default "Sheet1" if unused
    if (excel.tables.containsKey("Sheet1") &&
        excel.tables["Sheet1"]!.rows.isEmpty) {
      excel.delete("Sheet1");
    }

    final Uint8List fileBytes = Uint8List.fromList(excel.encode()!);
    return fileBytes;
  }

  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();
    final String assetPath = assetsImage().authLogoImageOtherDomain;

    final ByteData bytes = await rootBundle.load(assetPath);
    final Uint8List imageBytes = bytes.buffer.asUint8List();
    final image = pw.MemoryImage(imageBytes);

    // Function to build each employee's row with simplified layout
    pw.Widget buildEmployeeSection() {
      return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text("Employee Salary Details",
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
                  child: pw.Text('Present',
                      style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child: pw.Text('Absent',
                      style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child: pw.Text('Salary',
                      style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child: pw.Text('Status',
                      style: const pw.TextStyle(fontSize: 12))),
            ],
          ),
          ...adminSalaryContr.reportList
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
                          child: pw.Text('${employee.present ?? ""}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.absent ?? ""}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.salary ?? ""}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.status ?? ""}',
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
            child: pw.Text('Salary Report - ${adminSalaryContr.selectedMonth}',
                style: pw.TextStyle(fontSize: 18)),
          ),
          pw.SizedBox(height: 20),
          if (adminSalaryContr.reportList.isNotEmpty) buildEmployeeSection(),
        ],
      ),
    );

    return pdf.save();
  }

  Future<void> _sharePdf(BuildContext context, Uint8List pdfBytes) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final filePath =
          '${directory.path}/${'salary_${adminSalaryContr.selectedMonth}'}.pdf';
      final file = File(filePath);
      await file.writeAsBytes(pdfBytes);
      final XFile xFile = XFile(filePath);
      final box = context.findRenderObject() as RenderBox?;
      await Share.shareXFiles([xFile],
          text: 'salary_report_${adminSalaryContr.selectedMonth}',
          subject: 'Salary Report',
          sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size);
    } catch (e) {
      print('Error sharing PDF: $e');
    }
  }

  Future<void> _shareExcel(BuildContext context, Uint8List pdfBytes) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final filePath =
          '${directory.path}/${'salary_${adminSalaryContr.selectedMonth}'}.xlsx';
      final file = File(filePath);
      await file.writeAsBytes(pdfBytes);
      final XFile xFile = XFile(filePath);
      final box = context.findRenderObject() as RenderBox?;
      await Share.shareXFiles([xFile],
          text: 'salary_report_${adminSalaryContr.selectedMonth}',
          subject: 'Salary Report',
          sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size);
    } catch (e) {
      print('Error sharing PDF: $e');
    }
  }
}
