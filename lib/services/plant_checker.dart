import 'package:flutter_plante_faetter/models/plant_reading.dart';

class PlantChecker {
  static List<PlantMessage> getMessages(PlantReading reading) {
    final messages = <PlantMessage>[];

    final moisture = double.tryParse(reading.moisture);
    final temperature = double.tryParse(reading.temperature ?? '');
    final ph = double.tryParse(reading.ph ?? '');
    final ec = double.tryParse(reading.ec ?? '');

    if (moisture != null) {
      if (moisture < 20) {
        messages.add(PlantMessage("Very thirsty — water immediately 🏜️", MessageLevel.critical));
      } else if (moisture < 35) {
        messages.add(PlantMessage("Could use some water 💧", MessageLevel.warning));
      } else if (moisture > 80) {
        messages.add(PlantMessage("Overwatered — let it dry out 🌊", MessageLevel.critical));
      } else if (moisture > 65) {
        messages.add(PlantMessage("A little too wet 💦", MessageLevel.warning));
      } else {
        messages.add(PlantMessage("Moisture is good 💧", MessageLevel.ok));
      }
    }

    if (temperature != null) {
      if (temperature < 10) {
        messages.add(PlantMessage("Freezing cold — move somewhere warmer 🥶", MessageLevel.critical));
      } else if (temperature < 15) {
        messages.add(PlantMessage("A bit chilly 🌡️", MessageLevel.warning));
      } else if (temperature > 30) {
        messages.add(PlantMessage("Too hot — move away from heat 🔥", MessageLevel.critical));
      } else if (temperature > 25) {
        messages.add(PlantMessage("Getting warm — avoid direct sun ☀️", MessageLevel.warning));
      } else {
        messages.add(PlantMessage("Temperature is perfect 🌡️", MessageLevel.ok));
      }
    }

    if (ph != null) {
      if (ph < 5.0) {
        messages.add(PlantMessage("Soil is too acidic 🧪", MessageLevel.critical));
      } else if (ph < 5.5) {
        messages.add(PlantMessage("Soil is slightly too acidic", MessageLevel.warning));
      } else if (ph > 7.0) {
        messages.add(PlantMessage("Soil is too alkaline 🧱", MessageLevel.critical));
      } else if (ph > 6.5) {
        messages.add(PlantMessage("Soil is slightly too alkaline", MessageLevel.warning));
      } else {
        messages.add(PlantMessage("Soil pH is ideal ✅", MessageLevel.ok));
      }
    }

    if (ec != null) {
      if (ec < 0.4) {
        messages.add(PlantMessage("Very hungry — fertilize soon 🌱", MessageLevel.critical));
      } else if (ec < 0.8) {
        messages.add(PlantMessage("Could use a little more nutrients", MessageLevel.warning));
      } else if (ec > 2.5) {
        messages.add(PlantMessage("Too many nutrients — flush the soil 🚿", MessageLevel.critical));
      } else if (ec > 1.6) {
        messages.add(PlantMessage("Nutrient levels slightly high", MessageLevel.warning));
      } else {
        messages.add(PlantMessage("Nutrient levels are good 🌿", MessageLevel.ok));
      }
    }

    if (messages.isEmpty) {
      messages.add(PlantMessage("Everything looks great! 🌿", MessageLevel.ok));
    }

    return messages;
  }

  static String getStatus(PlantReading reading) {
    final messages = getMessages(reading);
    if (messages.any((m) => m.level == MessageLevel.critical)) {
      return "Your plant needs attention ⚠️";
    } else if (messages.any((m) => m.level == MessageLevel.warning)) {
      return "Your plant is doing okay 🌱";
    }
    return "Your plant is happy 🌿";
  }
}

enum MessageLevel { ok, warning, critical }

class PlantMessage {
  final String text;
  final MessageLevel level;
  const PlantMessage(this.text, this.level);
}