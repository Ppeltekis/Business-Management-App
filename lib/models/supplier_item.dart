class SupplierItem {
  final String name;
  final String contactPerson;
  final String phone;
  final String email;
  final String address;
  final List<String> products;
  final String notes;

  SupplierItem({
    required this.name,
    required this.contactPerson,
    required this.phone,
    required this.email,
    required this.address,
    required this.products,
    required this.notes,
  });
}