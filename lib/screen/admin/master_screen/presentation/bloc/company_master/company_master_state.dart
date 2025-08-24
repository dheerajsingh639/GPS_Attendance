abstract class CompanyMasterState {}

class CompanyMasterInitialState extends CompanyMasterState {}

class LoadingCompanyMasterAllCompanyState extends CompanyMasterState {}

class GotCompanyMasterAllCompanyState extends CompanyMasterState {}

class GotCompanyMasterAllCompanyErrorState extends CompanyMasterState {
  final String msg;

  GotCompanyMasterAllCompanyErrorState({required this.msg});
}

class CompanyMasterSaveClickedErrorState extends CompanyMasterState {
  final String msg;

  CompanyMasterSaveClickedErrorState({required this.msg});
}

class LoadingToSaveCompanyMasterState extends CompanyMasterState {}

class CompanyMasterSaveSuccessState extends CompanyMasterState {}

class CompanyMasterSaveErrorState extends CompanyMasterState {
  final String msg;

  CompanyMasterSaveErrorState({required this.msg});
}

class CompanyMasterClearControllerState extends CompanyMasterState {}

class CompanyMasterDisposedControllerState extends CompanyMasterState {}

class CompanyMasterEditClickedState extends CompanyMasterState {}

class CompanyMasterCompanyDeleteErrorState extends CompanyMasterState {
  String msg = "Error While Deleting Data";
}

class CompanyMasterCompanyDeletedState extends CompanyMasterState {
  String msg = "Delete Success";
}
