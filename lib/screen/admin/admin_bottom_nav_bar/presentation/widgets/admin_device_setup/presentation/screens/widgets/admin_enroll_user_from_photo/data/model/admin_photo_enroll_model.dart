class AdminPhotoEnrollModel {
  final String? deviceModelNo;
  final String? serialNo;
  final int? enrollNumber;
  final String? employeeName;
  final String? userPrivilege;
  final String? imageInBase64;

  AdminPhotoEnrollModel(
      {this.deviceModelNo,
      this.serialNo,
      this.enrollNumber,
      this.employeeName,
      this.userPrivilege,
      this.imageInBase64});
}
