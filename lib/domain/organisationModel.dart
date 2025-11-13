class OrganizationModel {
  String orgName;
  String licenseNumber;
  String bankName;
  String accountNumber;
  String ifscCode;
  String taxNumber;
  String orgAddress;
  String orgLocation;

  OrganizationModel({
    required this.orgName,
    required this.licenseNumber,
    required this.bankName,
    required this.accountNumber,
    required this.ifscCode,
    required this.taxNumber,
    required this.orgAddress,
    required this.orgLocation,
  });

  factory OrganizationModel.fromJson(Map<String, dynamic> json) {
    return OrganizationModel(
      orgName: json['name'],
      licenseNumber: json['license_number'],
      bankName: json['bank_name'],
      accountNumber: json['account_number'],
      ifscCode: json['ifsc'],
      taxNumber: json['tax_number'],
      orgAddress: json['address'],
      orgLocation: json['location'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': orgName,
      'license_number': licenseNumber,
      'bank_name': bankName,
      'account_number': accountNumber,
      'ifsc': ifscCode,
      'tax_number': taxNumber,
      'address': orgAddress,
      'location': orgLocation,
    };
  }
}
