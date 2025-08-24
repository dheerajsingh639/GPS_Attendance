import 'dart:io';
import 'dart:typed_data';

import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/data/model/admin_daily_present_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/presentation/bloc/admin_daily_reports_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/data/model/employee_attendance_api_modal.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/data/model/employee_attendance_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/data/repository/employee_attendance_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:share_plus/share_plus.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:excel/excel.dart' as xls;

class AdminEmployeeMonthlyReports extends StatefulWidget {
  final String employeeId;
  final String selectedMonth;
  final String employeeName;

  const AdminEmployeeMonthlyReports({
    super.key,
    required this.employeeId,
    required this.selectedMonth,
    required this.employeeName,
  });

  @override
  State<AdminEmployeeMonthlyReports> createState() =>
      _AdminEmployeeMonthlyReportsState();
}

class _AdminEmployeeMonthlyReportsState
    extends State<AdminEmployeeMonthlyReports> {
  late int monthIndex;
  late String selectedMonth;
  List<EmployeeAttendanceModel> attendanceList = [];
  bool isLoading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    monthIndex = now.month;
    selectedMonth =
        DateFormat('MMMM-yyyy').format(DateTime(now.year, monthIndex));
    fetchAttendanceData();
  }

  Future<void> fetchAttendanceData() async {
    setState(() {
      isLoading = true;
      error = "";
    });

    try {
      DateTime now = DateTime.now();
      DateTime selectedMonthDate =
          DateFormat('MMMM-yyyy').parse(widget.selectedMonth);

// Get the last day of the selected month correctly
      DateTime lastDayOfMonth =
          DateTime(selectedMonthDate.year, selectedMonthDate.month + 1, 0);

      int day = (selectedMonthDate.month == now.month &&
              selectedMonthDate.year == now.year)
          ? now.day
          : lastDayOfMonth.day;

      String date = "${widget.selectedMonth}-$day";
      final obj = EmployeeAttendanceApiModal(
        loginName: AppConstants.employeeLoginName.toString(),
        employeeId: widget.employeeId,
        date: date,
      );
      final result =
          await EmployeeAttendanceApi.getEmployeeMonthlyAttendance(obj);

      if (result is String) {
        setState(() {
          error = result;
          isLoading = false;
        });
      } else {
        final dateFormat = DateFormat('dd/MM/yyyy');

        result.sort((a, b) =>
            dateFormat.parse(a.date).compareTo(dateFormat.parse(b.date)));
        setState(() {
          attendanceList = result;
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
        ctx: context,
        title: "Attendance",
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
        isBackNeeded: true,
      ),
      body: Column(
        children: [
          const Divider(),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : error.isNotEmpty
                    ? Center(child: Text("Error: $error"))
                    : attendanceList.isNotEmpty
                        ? SingleChildScrollView(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.0.h),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    minWidth: MediaQuery.of(context).size.width,
                                  ),
                                  child: DataTable(
                                    columnSpacing: 10.h,
                                    horizontalMargin: 8.w,
                                    headingTextStyle: GoogleFonts.roboto(
                                      height: 1,
                                      fontSize: 12.5.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    border: TableBorder.all(color: Colors.grey),
                                    columns: const [
                                      DataColumn(
                                          label: Expanded(
                                              child: Text("Date",
                                                  textAlign:
                                                      TextAlign.center))),
                                      DataColumn(
                                          label: Expanded(
                                              child: Text("In",
                                                  textAlign:
                                                      TextAlign.center))),
                                      DataColumn(
                                          label: Expanded(
                                              child: Text("Out",
                                                  textAlign:
                                                      TextAlign.center))),
                                      DataColumn(
                                          label: Expanded(
                                              child: Text("Working \nHrs",
                                                  textAlign:
                                                      TextAlign.center))),
                                      DataColumn(
                                          label: Expanded(
                                              child: Text("Status",
                                                  textAlign:
                                                      TextAlign.center))),
                                    ],
                                    rows: List.generate(attendanceList.length,
                                        (index) {
                                      final data = attendanceList[index];
                                      return DataRow(cells: [
                                        DataCell(Center(
                                            child: Text(data.date,
                                                style: GoogleFonts.roboto(
                                                    fontSize: 11.sp)))),
                                        DataCell(Center(
                                            child: Text(data.inTime,
                                                style: GoogleFonts.roboto(
                                                    fontSize: 11.sp)))),
                                        DataCell(Center(
                                            child: Text(data.outTime,
                                                style: GoogleFonts.roboto(
                                                    fontSize: 11.sp)))),
                                        DataCell(Center(
                                            child: Text(data.workingHours,
                                                style: GoogleFonts.roboto(
                                                    fontSize: 11.sp)))),
                                        DataCell(Center(
                                            child: Text(data.status,
                                                style: GoogleFonts.roboto(
                                                    fontSize: 11.sp)))),
                                      ]);
                                    }),
                                  ),
                                ),
                              ),
                            ),
                          )
                        : const Center(child: Text("No data")),
          ),
        ],
      ),
    );
  }

  Future<Uint8List> generateExcel() async {
    final excel = xls.Excel.createExcel();

    void fillSheet(String sheetName, List<EmployeeAttendanceModel> data) {
      final xls.Sheet sheet = excel[sheetName];

// Title/Header row at the top
      sheet.appendRow([
        xls.TextCellValue('Employee Monthly Report - ${widget.selectedMonth}'),
      ]);

      sheet.appendRow([
        xls.TextCellValue(
            'Employee - ${widget.employeeName} - ${widget.employeeId}'),
      ]);

      // Empty row for spacing
      sheet.appendRow([]);

      // Header
      sheet.appendRow([
        xls.TextCellValue('Date'),
        xls.TextCellValue('In Time'),
        xls.TextCellValue('Out Time'),
        xls.TextCellValue('Status'),
        xls.TextCellValue('Working Hours')
      ]);

      // Rows
      for (var employee in data) {
        sheet.appendRow([
          xls.TextCellValue(employee.date ?? ''),
          xls.TextCellValue(employee.inTime ?? 'N/A'),
          xls.TextCellValue(employee.outTime ?? 'N/A'),
          xls.TextCellValue(employee.status ?? 'N/A'),
          xls.TextCellValue(employee.workingHours ?? 'N/A'),
        ]);
      }
    }

    if (attendanceList.isNotEmpty) {
      fillSheet("emp", attendanceList);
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
          pw.Text("Emplyee Attendance Details",
              style:
                  pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 10),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                  child:
                      pw.Text('Date', style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child: pw.Text('In Time',
                      style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child: pw.Text('Out Time',
                      style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child: pw.Text('Status',
                      style: const pw.TextStyle(fontSize: 12))),
              pw.Expanded(
                  child: pw.Text('Working hours',
                      style: const pw.TextStyle(fontSize: 12))),
            ],
          ),
          ...attendanceList
              .map((employee) => pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Expanded(
                          child: pw.Text('${employee.date}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.inTime}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.outTime ?? ""}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.status ?? ""}',
                              style: const pw.TextStyle(fontSize: 12))),
                      pw.Expanded(
                          child: pw.Text('${employee.workingHours ?? ""}',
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
            child: pw.Text('Monthly Report - ${widget.selectedMonth}',
                style: pw.TextStyle(fontSize: 18)),
          ),
          pw.SizedBox(height: 20),
          pw.Center(
            child: pw.Text(
                'Employee - ${widget.employeeName}-${widget.employeeId}',
                style: pw.TextStyle(fontSize: 18)),
          ),
          if (attendanceList.isNotEmpty) buildEmployeeSection(),
        ],
      ),
    );

    return pdf.save();
  }

  Future<void> _sharePdf(BuildContext context, Uint8List pdfBytes) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final filePath =
          '${directory.path}/${'monthly_${widget.selectedMonth}_${widget.employeeId}'}.pdf';
      final file = File(filePath);
      await file.writeAsBytes(pdfBytes);
      final XFile xFile = XFile(filePath);
      final box = context.findRenderObject() as RenderBox?;
      await Share.shareXFiles([xFile],
          text: 'monthly_report_${widget.employeeName}',
          subject: '${widget.selectedMonth}',
          sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size);
    } catch (e) {
      print('Error sharing PDF: $e');
    }
  }

  Future<void> _shareExcel(BuildContext context, Uint8List pdfBytes) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final filePath =
          '${directory.path}/${'monthly_${widget.selectedMonth}_${widget.employeeName}'}.xlsx';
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
}
