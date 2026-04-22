class PlantReading {
  int id;
  int plantId;
  int moisture;
  int? temperature;
  String timestamp;

  PlantReading({
    required this.id,
    required this.plantId,
    required this.moisture,
    this.temperature,
    required this.timestamp,
  });

  PlantReading.fromJson(Map<String, dynamic> json)
    : id = json['id'] as int,
        plantId = json['plantId'] as int,
        moisture = json['moisture'] as int,
        temperature = json['temperature'] as int?,
        timestamp = json['timestamp'] as String;
}