import '../models/activity.dart';
import '../models/dining_venue.dart';
import '../models/guest_profile.dart';
import '../models/itinerary.dart';
import '../models/voyage.dart';

abstract final class MockCruiseData {
  static final voyage = Voyage(
    shipName: 'MV Aurelia',
    routeName: 'Eastern Caribbean Reverie',
    sailingDate: DateTime.now().add(const Duration(days: 42)),
    returnDate: DateTime.now().add(const Duration(days: 49)),
    nights: 7,
    currentPort: 'Port Everlight',
  );

  static const weather = VoyageWeather(
    condition: 'Clear skies',
    temperature: 82,
    wind: 'E 9 kt',
    seaState: 'Gentle',
  );

  static const guest = GuestProfile(
    name: 'Avery Morgan',
    memberTier: 'Gold Harbor',
    stateroom: 'Deck 10 - Suite 1062',
    bookingNumber: 'VM-487293',
    travelParty: [
      TravelGuest(
        name: 'Jordan Morgan',
        role: 'Adult',
        preferences: ['Window dining', 'Spa access'],
      ),
      TravelGuest(
        name: 'Riley Morgan',
        role: 'Teen',
        preferences: ['Arcade', 'Snorkeling'],
      ),
      TravelGuest(
        name: 'Taylor Morgan',
        role: 'Child',
        preferences: ['Kids club', 'Early seating'],
      ),
    ],
  );

  static const activities = [
    CruiseActivity(
      id: 'reef-yoga',
      title: 'Sunrise Reef Yoga',
      category: ActivityCategory.wellness,
      location: 'Aft Serenity Deck',
      timeLabel: '6:45 AM',
      duration: '45 min',
      capacityLabel: '12 spots left',
      imageSeed: 'reef',
      description:
          'A slow-flow yoga session with guided breathing, warm sea air, and panoramic wake views.',
      highlights: ['Mats provided', 'Beginner friendly', 'Fresh juice service'],
    ),
    CruiseActivity(
      id: 'charted-skies',
      title: 'Charted Skies Planetarium',
      category: ActivityCategory.enrichment,
      location: 'Celestial Lounge',
      timeLabel: '9:30 PM',
      duration: '50 min',
      capacityLabel: 'Open seating',
      imageSeed: 'stars',
      description:
          'A hosted night-sky experience mapping constellations visible over the Caribbean.',
      highlights: ['Astronomer hosted', 'Family friendly', 'Low-light lounge'],
    ),
    CruiseActivity(
      id: 'bluewater-rush',
      title: 'Bluewater Rush Simulator',
      category: ActivityCategory.adventure,
      location: 'Deck 14 Adventure Bay',
      timeLabel: '2:00 PM',
      duration: '30 min',
      capacityLabel: 'Reserve recommended',
      imageSeed: 'wave',
      description:
          'A motion-based surf challenge tuned for first-timers and competitive wave riders.',
      highlights: ['Photo moment', 'Height rules apply', 'Dry gear included'],
    ),
    CruiseActivity(
      id: 'gilded-stage',
      title: 'The Gilded Stage Revue',
      category: ActivityCategory.entertainment,
      location: 'Mariner Theater',
      timeLabel: '7:45 PM',
      duration: '70 min',
      capacityLabel: 'Doors open 7:15 PM',
      imageSeed: 'stage',
      description:
          'A polished live production with original music, elegant costumes, and oceanic stagecraft.',
      highlights: ['Live orchestra', 'Reserved suites row', 'All ages'],
    ),
    CruiseActivity(
      id: 'little-captains',
      title: 'Little Captains Workshop',
      category: ActivityCategory.family,
      location: 'Harbor Kids Club',
      timeLabel: '10:15 AM',
      duration: '60 min',
      capacityLabel: 'Check-in required',
      imageSeed: 'compass',
      description:
          'Young sailors craft a compass journal and learn playful navigation basics.',
      highlights: ['Ages 5-10', 'Crew supervised', 'Take-home craft'],
    ),
  ];

  static const diningVenues = [
    DiningVenue(
      id: 'solara',
      name: 'Solara',
      cuisine: 'Coastal Mediterranean',
      deck: 'Deck 5 Midship',
      hours: '5:30 PM - 10:00 PM',
      dressCode: 'Resort elegant',
      reservationStatus: 'Table held at 7:15 PM',
      accentSeed: 'sun',
      description:
          'Bright seafood, handmade pastas, pressed olive oils, and golden-hour views from a glass-lined dining room.',
      signatureItems: ['Charred octopus', 'Saffron risotto', 'Lemon olive cake'],
    ),
    DiningVenue(
      id: 'ember',
      name: 'Ember & Tide',
      cuisine: 'Steakhouse and raw bar',
      deck: 'Deck 8 Forward',
      hours: '6:00 PM - 11:00 PM',
      dressCode: 'Smart attire',
      reservationStatus: 'Limited availability',
      accentSeed: 'ember',
      description:
          'A refined grill room pairing dry-aged cuts, chilled shellfish, and tableside sauces.',
      signatureItems: ['Ribeye cap', 'Oyster flight', 'Smoked salt pavlova'],
    ),
    DiningVenue(
      id: 'lanai',
      name: 'The Lanai Room',
      cuisine: 'Island garden cafe',
      deck: 'Deck 11 Aft',
      hours: '7:00 AM - 3:00 PM',
      dressCode: 'Casual',
      reservationStatus: 'Walk-in',
      accentSeed: 'garden',
      description:
          'An airy breakfast and lunch venue with tropical fruit, grain bowls, and shaded terrace seating.',
      signatureItems: ['Papaya parfait', 'Ahi bowl', 'Guava iced tea'],
    ),
  ];

  static const itinerary = [
    ItineraryDay(
      dayNumber: 1,
      title: 'Sail Away',
      dateLabel: 'Mon, Jun 22',
      portName: 'Port Everlight',
      summary: 'Board, explore the ship, and celebrate departure under the open sky.',
      events: [
        ItineraryEvent(
          id: 'e1',
          time: '11:30 AM',
          title: 'Priority Suite Boarding',
          location: 'Terminal Lounge B',
          category: ActivityCategory.family,
          description: 'Welcome refreshments and expedited stateroom access.',
        ),
        ItineraryEvent(
          id: 'e2',
          time: '4:30 PM',
          title: 'Champagne Sail Away',
          location: 'Pool Deck',
          category: ActivityCategory.entertainment,
          description: 'Live steel drums, mocktails, and departure views.',
        ),
      ],
    ),
    ItineraryDay(
      dayNumber: 2,
      title: 'At Sea',
      dateLabel: 'Tue, Jun 23',
      portName: 'Open Ocean',
      summary: 'A full day for wellness, shows, dining, and quiet corners.',
      events: [
        ItineraryEvent(
          id: 'e3',
          time: '6:45 AM',
          title: 'Sunrise Reef Yoga',
          location: 'Aft Serenity Deck',
          category: ActivityCategory.wellness,
          description: 'Gentle movement with ocean air and wake views.',
        ),
        ItineraryEvent(
          id: 'e4',
          time: '7:45 PM',
          title: 'The Gilded Stage Revue',
          location: 'Mariner Theater',
          category: ActivityCategory.entertainment,
          description: 'Original musical production for all ages.',
        ),
      ],
    ),
    ItineraryDay(
      dayNumber: 3,
      title: 'Cove Day',
      dateLabel: 'Wed, Jun 24',
      portName: 'Azure Key',
      summary: 'Tender ashore for beach cabanas, snorkeling, and island dining.',
      events: [
        ItineraryEvent(
          id: 'e5',
          time: '9:00 AM',
          title: 'Private Cove Tender',
          location: 'Tender Gate 2',
          category: ActivityCategory.adventure,
          description: 'Reserved tender window for beach club guests.',
        ),
        ItineraryEvent(
          id: 'e6',
          time: '1:30 PM',
          title: 'Reef Guide Snorkel',
          location: 'North Lagoon',
          category: ActivityCategory.adventure,
          description: 'Small-group reef tour with naturalist narration.',
        ),
      ],
    ),
  ];
}
