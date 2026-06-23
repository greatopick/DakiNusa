class MountainModel {
  int? id;
  String name;
  String location;
  String height;

  MountainModel({
    this.id,
    required this.name,
    required this.location,
    required this.height,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'height': height,
    };
  }

  factory MountainModel.fromMap(
      Map<String, dynamic> map) {
    return MountainModel(
      id: map['id'],
      name: map['name'],
      location: map['location'],
      height: map['height'],
    );
  }
}