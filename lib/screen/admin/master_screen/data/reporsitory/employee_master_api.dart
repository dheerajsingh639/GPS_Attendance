import 'dart:async';
import 'dart:convert';
import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/employee_master/employee_master_delete_model.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/employee_master/employee_master_employee_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/employee_master/employee_master_photo_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/employee_master/employee_master_shift_details_api_model.dart';
import 'package:dio/dio.dart';
import 'package:xml/xml.dart' as xml;

class EmployeeMasterAPi {

  static Future<dynamic> getAllEmployees() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <EmployeeListwithdetails xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </EmployeeListwithdetails>
  </soap:Body>
</soap:Envelope>
''';

    try {
      final response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/EmployeeListwithdetails',
          },
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('EmployeeListwithdetailsResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        return result;
      }
      return "Server error: ${response.statusCode}";
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else if (e is Exception) {
        errorMsg = "Unexpected error occurred.";
      } else {
        errorMsg = "Unknown error. Please contact support.";
      }
      return errorMsg;
    }
  }


  static getAllCompany() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Bind_Company_List xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Bind_Company_List>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Bind_Company_List',
          },
          validateStatus: (status) => true,
        ),
      );
      // //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Bind_Company_ListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // //print('get all Company for emp Sent Response: ${result}');
        return result;
      }
      return [];
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static getAllBranch() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Bind_Branch_List xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Bind_Branch_List>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Bind_Branch_List',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Bind_Branch_ListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // //print('get all Branch for emp Sent Response: ${result}');
        return result;
      }
      return [];
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static getAllDept() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Bind_Department_List xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Bind_Department_List>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Bind_Department_List',
          },
          validateStatus: (status) => true,
        ),
      );
      // //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Bind_Department_ListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // //print('get all dept for emp Sent Response: ${result}');
        return result;
      }
      return [];
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static getAllDesignation() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Bind_Designation_List xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Bind_Designation_List>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Bind_Designation_List',
          },
          validateStatus: (status) => true,
        ),
      );
      // //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Bind_Designation_ListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // //print('get all desig for emp Sent Response: ${result}');
        return result;
      }
      return [];
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static getAllShift() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Bind_Shift_List xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Bind_Shift_List>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Bind_Shift_List',
          },
          validateStatus: (status) => true,
        ),
      );
      // //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Bind_Shift_ListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // //print('get all Shift for emp Sent Response: ${result}');
        return result;
      }
      return [];
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static getAllOfficeTimePolicy() async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Bind_OfficeTimePolicy_List xmlns="http://tempuri.org/">
      <loginname>${AppConstants.employeeLoginName}</loginname>
      <username>${AppConstants.employeeCode}</username>
    </Bind_OfficeTimePolicy_List>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Bind_OfficeTimePolicy_List',
          },
          validateStatus: (status) => true,
        ),
      );
      // //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Bind_OfficeTimePolicy_ListResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // //print('get all office for emp Sent Response: ${result}');
        return result;
      }
      return [];
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static getShiftDetails(EmployeeMasterShiftDetailsApiModel val) async {
    //print(val.id);
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Get_SHiftDetails_ByID xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <shiftID>${val.id}</shiftID>
    </Get_SHiftDetails_ByID>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Get_SHiftDetails_ByID',
          },
          validateStatus: (status) => true,
        ),
      );
      //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Get_SHiftDetails_ByIDResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);
        // //print('get Shift details for emp Sent Response: ${result}');
        return result;
      }
      return [];
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static insertEmployee(EmployeeMasterEmployeeModal val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Insert_Employee xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.userName}</username>
      <Empcode>${val.employeeCode}</Empcode>
      <Cardno>${val.cardNo}</Cardno>
      <Employeename>${val.employeeName}</Employeename>
      <CompanyID>${val.companyId}</CompanyID>
      <Branchid>${val.branchId}</Branchid>
      <deptid>${val.deptId}</deptid>
      <degig_id>${val.desigId}</degig_id>
      <shiftId>${val.shiftId}</shiftId>
      <shiftcode>${val.shiftCode}</shiftcode>
      <FirstOffDay>${val.firstoffDay}</FirstOffDay>
      <SecondOffDaytype>${val.secondoffDayType}</SecondOffDaytype>
      <SecondOffDay>${val.secondoffDay}</SecondOffDay>
      <HalfDayShiftID>${val.halfDayShiftId}</HalfDayShiftID>
      <SecondWeekOffDays>${val.secondWeekOffDays}</SecondWeekOffDays>
      <PolicyId>${val.policyId}</PolicyId>
      <allownotification>${val.allowNotification}</allownotification>
      <ActiveGeo>${val.activeGeo}</ActiveGeo>
      <branch_access>${val.branchAccess}</branch_access>
      <Phoneno>${val.phoneNumber}</Phoneno>
      <temp1>${val.attendanceMode}</temp1>
      <BasicSalary>${val.basicSalary}</BasicSalary>
    </Insert_Employee>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Insert_Employee',
          },
          validateStatus: (status) => true,
        ),
      );
      //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Insert_EmployeeResult').first;
        final innerXml = resultNode.innerText;

        // //print('insert emp Sent Response: ${innerXml}');
        return innerXml.contains("New") ? true : innerXml;
      }
      return false;
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static updateEmployee(EmployeeMasterEmployeeModal val) async {
    // log("${val.companyId}");
    // log("${val.branchId}");
    // log("${val.deptId}");
    // log("${val.desigId}");
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Update_Employee xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.userName}</username>
      <Empid>${val.id}</Empid>
      <Empcode>${val.employeeCode}</Empcode>
      <Cardno>${val.cardNo}</Cardno>
      <Employeename>${val.employeeName}</Employeename>
      <CompanyID>${val.companyId}</CompanyID>
      <Branchid>${val.branchId}</Branchid>
      <deptid>${val.deptId}</deptid>
      <degig_id>${val.desigId}</degig_id>
      <shiftId>${val.shiftId}</shiftId>
      <shiftcode>${val.shiftCode}</shiftcode>
      <FirstOffDay>${val.firstoffDay}</FirstOffDay>
      <SecondOffDaytype>${val.secondoffDayType}</SecondOffDaytype>
      <SecondOffDay>${val.secondoffDay}</SecondOffDay>
      <HalfDayShiftID>${val.halfDayShiftId}</HalfDayShiftID>
      <SecondWeekOffDays>${val.secondWeekOffDays}</SecondWeekOffDays>
      <PolicyId>${val.policyId}</PolicyId>
      <allownotification>${val.allowNotification}</allownotification>
      <ActiveGeo>${val.activeGeo}</ActiveGeo>
      <branch_access>${val.branchAccess}</branch_access>
      <Phoneno>${val.phoneNumber}</Phoneno>
      <temp1>${val.attendanceMode}</temp1>
      <BasicSalary>${val.basicSalary}</BasicSalary>
    </Update_Employee>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Update_Employee',
          },
          validateStatus: (status) => true,
        ),
      );
      //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Update_EmployeeResult').first;
        final innerXml = resultNode.innerText;

        // //print('update emp Sent Response: ${innerXml}');
        return innerXml.contains("Update") ? true : innerXml;
      }
      return false;
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static updateEmployeePhoto(EmployeeMasterPhotoApiModal val) async {
    // log(val.image.toString());
    // log(val.employeeIdOfUser.toString());
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <UpdateEmpPhoto xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <EmpCode>${val.employeeIdOfUser}</EmpCode>
      <Photo>${val.image}</Photo>
    </UpdateEmpPhoto>
  </soap:Body>
</soap:Envelope>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/UpdateEmpPhoto',
          },
          validateStatus: (status) => true,
        ),
      );
      // //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('UpdateEmpPhotoResult').first;
        final innerXml = resultNode.innerText;

        // //print('update photo emp Sent Response: ${innerXml}');
        return innerXml.contains("Update") ? true : innerXml;
      }
      return false;
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static getEmployeePhoto(EmployeeMasterPhotoApiModal val) async {
    // log(val.loginName.toString());
    // log(val.employeeIdOfUser.toString());
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <GetEmpPhoto xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <Empcode>${val.employeeIdOfUser}</Empcode>
    </GetEmpPhoto>
  </soap:Body>
</soap:Envelope>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/GetEmpPhoto',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode = document.findAllElements('GetEmpPhotoResult').first;
        final innerXml = resultNode.children.first.text;

        // log('get photo emp Sent Response: ${(innerXml)}');
        return innerXml;
      }
      return false;
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static deleteEmployee(EmployeeMasterDeleteModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Delete_Employee xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <Empid>${val.id}</Empid>
    </Delete_Employee>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Delete_Employee',
          },
          validateStatus: (status) => true,
        ),
      );
      // //print(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Delete_EmployeeResult').first;
        final innerXml = resultNode.innerText;

        //print('delete emp Sent Response: ${innerXml}');
        return innerXml.contains("Delete") ? true : innerXml;
      }
      return false;
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }

  static getEmployeeDetails(EmployeeMasterDeleteModel val) async {
    final String soapEnvelope = '''
<soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <Select_Employee_ByID xmlns="http://tempuri.org/">
      <loginname>${val.loginName}</loginname>
      <username>${val.employeeCode}</username>
      <Empid>${val.id}</Empid>
    </Select_Employee_ByID>
  </soap:Body>
</soap:Envelope>
''';

    try {
      Response response = await dio.post(
        '',
        data: soapEnvelope,
        options: Options(
          headers: {
            'Content-Type': 'text/xml; charset=utf-8',
            'SOAPAction': 'http://tempuri.org/Select_Employee_ByID',
          },
          validateStatus: (status) => true,
        ),
      );
      // log(response.data);
      if (response.statusCode == 200) {
        final document = xml.XmlDocument.parse(response.data);
        final resultNode =
            document.findAllElements('Select_Employee_ByIDResult').first;
        final innerXml = resultNode.innerText;
        final List<dynamic> result = jsonDecode(innerXml);

        // //print('get emp Sent Response: ${(result)}');
        return result;
      }
      return "Error while getting user details";
    } catch (e) {
      String errorMsg;
      if (e is DioError) {
        errorMsg = "Network issue. Please check your internet connection.";
      } else if (e is TimeoutException) {
        errorMsg = "Request timed out. Please try again.";
      } else if (e is FormatException) {
        errorMsg = "Invalid server response. Please contact support.";
      } else {
        errorMsg = "Unexpected error occurred while inserting employee.";
      }
      return errorMsg;
    }
  }
}
