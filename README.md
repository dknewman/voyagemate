# VoyageMate

VoyageMate is a portfolio-quality Flutter cruise companion app for a fictional premium cruise line. It is inspired by the polish and clarity of modern luxury travel apps while using only original naming, UI elements, gradients, icons, and mock data.

## Highlights

- Feature-first Flutter architecture
- Riverpod state management
- GoRouter navigation with a persistent bottom shell
- Light and dark Material 3 themes
- Onboarding, home dashboard, itinerary, activities, dining, and guest profile flows
- Search, filtering, favorites, loading/error/empty states
- Mock repository layer that can be replaced by a real API
- No copyrighted cruise-line branding or third-party assets

## Architecture

```text
lib/
  main.dart
  src/
    app.dart
    core/
      data/
      models/
      repositories/
      router/
      theme/
      widgets/
    features/
      activities/
      dining/
      home/
      itinerary/
      onboarding/
      profile/
      shell/
```

The app keeps shared concerns in `core` and user-facing flows in `features`. Screens consume typed repository providers instead of importing mock data directly, which keeps the UI ready for a future API-backed implementation.

## Getting Started

Install Flutter, then run:

```bash
flutter pub get
flutter run
```

If you created the repository from these source files without platform folders, generate them once:

```bash
flutter create --platforms=ios,android .
flutter pub get
flutter run
```

## Screens

- Onboarding: premium intro carousel with original ocean visuals
- Home: personalized voyage summary, countdown, weather, itinerary preview, and quick actions
- Itinerary: day selector and category filtering
- Explore: searchable activities with category filters and favorite state
- Dining: restaurant cards, reservation-style status, and detail pages
- Guest: profile, booking summary, travel party, and settings entry points

## Portfolio Notes

This project is intentionally built as a clean public portfolio sample. It avoids generated model code to keep the repository approachable, uses realistic mock data, and separates presentation from data access so the same UI can later connect to REST, GraphQL, or local persistence.
