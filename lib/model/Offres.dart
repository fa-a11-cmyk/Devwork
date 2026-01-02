class Offres {
  String id;
  String name;
  String email;
  int phone;
  String country;
  String framework;
  String cv;
  String updated;

  Offres({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.country,
    required this.framework,
    required this.cv,
    required this.updated,
  });

  factory Offres.fromJson(Map<String, dynamic> json) {
    return Offres(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as int,
      country: json['country'] as String,
      framework: json['framework'] as String,
      cv: json['cv'] as String,
      updated: json['updated'] as String,
    );
  }

  @override
  String toString() {
    return 'Offres{id: $id, name: $name, email: $email, phone: $phone, country: $country, framework: $framework, cv: $cv}';
  }
}

