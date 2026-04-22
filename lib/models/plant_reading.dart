class PlantReading {
  int id;
  int plantId;
  String moisture;
  String? temperature;
  String? ph;
  String? ec;
  String timestamp;

  PlantReading({
    required this.id,
    required this.plantId,
    required this.moisture,
    this.temperature,
    required this.timestamp,
    required this.ph,
    required this.ec,
  });

  PlantReading.fromJson(Map<String, dynamic> json)
    : id = json['id'] as int,
        plantId = json['plantId'] as int,
        moisture = json['moisture'] as String,
        temperature = json['temperature'] as String?,
        timestamp = json['timestamp'] as String,
        ph = json['ph'] as String?,
        ec = json['ec'] as String?;
}