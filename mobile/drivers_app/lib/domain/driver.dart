/// One driver on the list.
class Driver {
  const Driver({
    required this.id,
    required this.name,
    required this.phone,
    required this.isActive,
  });

  factory Driver.fromJson(Map<String, Object?> json) => Driver(
    id: json['id'] as int,
    name: json['name'] as String,
    phone: json['phone'] as String,
    isActive: json['status'] == 'active',
  );

  final int id;
  final String name;
  final String phone;
  final bool isActive;
}
