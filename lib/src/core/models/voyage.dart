class Voyage {
  const Voyage({
    required this.shipName,
    required this.routeName,
    required this.sailingDate,
    required this.returnDate,
    required this.nights,
    required this.currentPort,
  });

  final String shipName;
  final String routeName;
  final DateTime sailingDate;
  final DateTime returnDate;
  final int nights;
  final String currentPort;

  int get daysUntilSailing {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final sailDay = DateTime(sailingDate.year, sailingDate.month, sailingDate.day);
    return sailDay.difference(today).inDays.clamp(0, 999);
  }
}

class VoyageWeather {
  const VoyageWeather({
    required this.condition,
    required this.temperature,
    required this.wind,
    required this.seaState,
  });

  final String condition;
  final int temperature;
  final String wind;
  final String seaState;
}
