class Plant {
  int id;
  String plantName;

  Plant({required this.id, required this.plantName});

  Plant.fromJson(Map<String, dynamic> json)
    : id = json['id'] as int,
    plantName = json['plantName'] as String;
}