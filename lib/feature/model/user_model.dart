class DummyUser {
  const DummyUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.phone,
    required this.age,
    required this.gender,
    required this.image,
    required this.role,
    required this.companyName,
    required this.companyTitle,
    required this.city,
    required this.country,
  });

  final int id;
  final String firstName;
  final String lastName;
  final String username;
  final String email;
  final String phone;
  final int age;
  final String gender;
  final String image;
  final String role;
  final String companyName;
  final String companyTitle;
  final String city;
  final String country;

  String get fullName => '$firstName $lastName';

  factory DummyUser.fromJson(Map<String, dynamic> json) {
    final company = json['company'] as Map<String, dynamic>? ?? const {};
    final address = json['address'] as Map<String, dynamic>? ?? const {};

    return DummyUser(
      id: (json['id'] as num?)?.toInt() ?? 0,
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      age: (json['age'] as num?)?.toInt() ?? 0,
      gender: json['gender'] as String? ?? '',
      image: json['image'] as String? ?? '',
      role: json['role'] as String? ?? 'user',
      companyName: company['name'] as String? ?? 'N/A',
      companyTitle: company['title'] as String? ?? 'N/A',
      city: address['city'] as String? ?? 'N/A',
      country: address['country'] as String? ?? 'N/A',
    );
  }
}
