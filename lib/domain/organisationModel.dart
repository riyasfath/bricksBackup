class OrganizationModel {
  String name;
  String licenseNumber;
  String bankName;
  String accountNumber;
  String ifsc;
  String taxNumber;
  String address;
  String location;

  OrganizationModel({
    required this.name,
    required this.licenseNumber,
    required this.bankName,
    required this.accountNumber,
    required this.ifsc,
    required this.taxNumber,
    required this.address,
    required this.location,
  });

  factory OrganizationModel.fromJson(Map<String, dynamic> json) {
    return OrganizationModel(
      name: json['name'],
      licenseNumber: json['license_number'],
      bankName: json['bank_name'],
      accountNumber: json['account_number'],
      ifsc: json['ifsc'],
      taxNumber: json['tax_number'],
      address: json['address'],
      location: json['location'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'license_number': licenseNumber,
      'bank_name': bankName,
      'account_number': accountNumber,
      'ifsc': ifsc,
      'tax_number': taxNumber,
      'address': address,
      'location': location,
    };
  }
}
