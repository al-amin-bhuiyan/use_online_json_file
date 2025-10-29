class person {
  String name;
  int age;
  String country;
  String image;

  person({
    required this.name,
    required this.age,
    required this.country,
    required this.image,
  });

  factory person.named(Map<String, dynamic> json) {
    return person(
      name: json['name'],
      age: json['age'],
      country: json['country'],
      image: json['image'],
    );
  }
}
