class GuestProfile {
  const GuestProfile({
    required this.name,
    required this.memberTier,
    required this.stateroom,
    required this.bookingNumber,
    required this.travelParty,
  });

  final String name;
  final String memberTier;
  final String stateroom;
  final String bookingNumber;
  final List<TravelGuest> travelParty;
}

class TravelGuest {
  const TravelGuest({
    required this.name,
    required this.role,
    required this.preferences,
  });

  final String name;
  final String role;
  final List<String> preferences;
}
