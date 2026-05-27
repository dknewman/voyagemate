import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/activity.dart';
import '../models/dining_venue.dart';
import '../models/guest_profile.dart';
import '../models/itinerary.dart';
import '../models/voyage.dart';
import 'cruise_repository.dart';

final cruiseRepositoryProvider = Provider<CruiseRepository>((ref) {
  return CruiseRepository();
});

final voyageProvider = FutureProvider<Voyage>((ref) {
  return ref.watch(cruiseRepositoryProvider).fetchVoyage();
});

final weatherProvider = FutureProvider<VoyageWeather>((ref) {
  return ref.watch(cruiseRepositoryProvider).fetchWeather();
});

final guestProfileProvider = FutureProvider<GuestProfile>((ref) {
  return ref.watch(cruiseRepositoryProvider).fetchGuestProfile();
});

final itineraryProvider = FutureProvider<List<ItineraryDay>>((ref) {
  return ref.watch(cruiseRepositoryProvider).fetchItinerary();
});

final activitiesProvider = FutureProvider<List<CruiseActivity>>((ref) {
  return ref.watch(cruiseRepositoryProvider).fetchActivities();
});

final activityProvider = FutureProvider.family<CruiseActivity?, String>((ref, id) {
  return ref.watch(cruiseRepositoryProvider).findActivity(id);
});

final diningVenuesProvider = FutureProvider<List<DiningVenue>>((ref) {
  return ref.watch(cruiseRepositoryProvider).fetchDiningVenues();
});

final diningVenueProvider = FutureProvider.family<DiningVenue?, String>((ref, id) {
  return ref.watch(cruiseRepositoryProvider).findDiningVenue(id);
});

final savedActivitiesProvider =
    StateNotifierProvider<SavedActivitiesNotifier, Set<String>>((ref) {
  return SavedActivitiesNotifier();
});

class SavedActivitiesNotifier extends StateNotifier<Set<String>> {
  SavedActivitiesNotifier() : super(<String>{});

  void toggle(String id) {
    final updated = {...state};
    updated.contains(id) ? updated.remove(id) : updated.add(id);
    state = updated;
  }
}
