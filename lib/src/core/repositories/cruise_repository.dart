import '../data/mock_cruise_data.dart';
import '../models/activity.dart';
import '../models/dining_venue.dart';
import '../models/guest_profile.dart';
import '../models/itinerary.dart';
import '../models/voyage.dart';

class CruiseRepository {
  Future<Voyage> fetchVoyage() async => MockCruiseData.voyage;
  Future<VoyageWeather> fetchWeather() async => MockCruiseData.weather;
  Future<GuestProfile> fetchGuestProfile() async => MockCruiseData.guest;
  Future<List<ItineraryDay>> fetchItinerary() async => MockCruiseData.itinerary;
  Future<List<CruiseActivity>> fetchActivities() async => MockCruiseData.activities;
  Future<List<DiningVenue>> fetchDiningVenues() async => MockCruiseData.diningVenues;

  Future<CruiseActivity?> findActivity(String id) async {
    final activities = await fetchActivities();
    for (final activity in activities) {
      if (activity.id == id) {
        return activity;
      }
    }
    return null;
  }

  Future<DiningVenue?> findDiningVenue(String id) async {
    final venues = await fetchDiningVenues();
    for (final venue in venues) {
      if (venue.id == id) {
        return venue;
      }
    }
    return null;
  }
}
