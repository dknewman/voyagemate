class DiningVenue {
  const DiningVenue({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.deck,
    required this.hours,
    required this.dressCode,
    required this.description,
    required this.signatureItems,
    required this.reservationStatus,
    required this.accentSeed,
  });

  final String id;
  final String name;
  final String cuisine;
  final String deck;
  final String hours;
  final String dressCode;
  final String description;
  final List<String> signatureItems;
  final String reservationStatus;
  final String accentSeed;
}
