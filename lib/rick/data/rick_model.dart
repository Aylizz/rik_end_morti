class RickModel {
  final int id;
  final String name;
  final String status;
  final String image;

  RickModel({
    required this.id,
    required this.name,
    required this.status,
    required this.image,
  });

  factory RickModel.fromJson(Map<String, dynamic> json) {
    return RickModel(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      image: json['image'],
    );
  }
}