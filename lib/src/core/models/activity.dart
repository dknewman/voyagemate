enum ActivityCategory { wellness, adventure, entertainment, family, enrichment }

extension ActivityCategoryLabel on ActivityCategory {
  String get label => switch (this) {
        ActivityCategory.wellness => 'Wellness',
        ActivityCategory.adventure => 'Adventure',
        ActivityCategory.entertainment => 'Shows',
        ActivityCategory.family => 'Family',
        ActivityCategory.enrichment => 'Learning',
      };
}

class CruiseActivity {
  const CruiseActivity({
    required this.id,
    required this.title,
    required this.category,
    required this.location,
    required this.timeLabel,
    required this.duration,
    required this.description,
    required this.highlights,
    required this.capacityLabel,
    required this.imageSeed,
  });

  final String id;
  final String title;
  final ActivityCategory category;
  final String location;
  final String timeLabel;
  final String duration;
  final String description;
  final List<String> highlights;
  final String capacityLabel;
  final String imageSeed;
}
