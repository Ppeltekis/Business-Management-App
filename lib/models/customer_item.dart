class CustomerItem {
  final String name;
  final String email;
  final String phone;
  final int orders;

  CustomerItem({
    required this.name,
    required this.email,
    required this.phone,
    required this.orders,
  });

  CustomerItem copyWith({
    String? name,
    String? email,
    String? phone,
    int? orders,
  }) {
    return CustomerItem(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      orders: orders ?? this.orders,
    );
  }
}