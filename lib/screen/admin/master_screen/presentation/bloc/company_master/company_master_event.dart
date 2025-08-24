abstract class CompanyMasterEvent {}

class GetCompanyMasterAllCompanyEvent extends CompanyMasterEvent {}

class CompanyMasterSaveClickedEvent extends CompanyMasterEvent {}

class CompanyMasterClearControllerEvent extends CompanyMasterEvent {}

// class CompanyMasterDisposeControllerEvent extends CompanyMasterEvent {}

class CompanyMasterEditClickedEvent extends CompanyMasterEvent {
  final dynamic data;

  CompanyMasterEditClickedEvent({required this.data});
}

class CompanyMasterCompanyDeleteEvent extends CompanyMasterEvent {
  final int id;

  CompanyMasterCompanyDeleteEvent({required this.id});
}
