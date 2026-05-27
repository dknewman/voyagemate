import 'activity.dart';

class ItineraryDay {
  const ItineraryDay({
    required this.dayNumber,
    required this.title,
    required this.dateLabel,
    required this.portName,
    required this.summary,
    required this.events,
  });

  final int dayNumber;
  final String title;
  final String dateLabel;
  final String portName;
  final String summary;
  final List<ItineraryEvent> events;
}

class ItineraryEvent {
  const ItineraryEvent({
    required this.id,
    required this.time,
    required this.title,
    required this.location,
    required this.category,
    required this.description,
  });

  final String id;
  final String time;
  final String title;
  final String location;
  final ActivityCategory category;
  final String description;
}
