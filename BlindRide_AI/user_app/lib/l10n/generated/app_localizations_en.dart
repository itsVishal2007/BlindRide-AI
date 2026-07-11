// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'BlindRide';

  @override
  String get splashTagline => 'Your ride, on time, every time.';

  @override
  String homeGreeting(String name) {
    return 'Hello, $name!';
  }

  @override
  String get homeWhereTo => 'Where would you like to go?';

  @override
  String get homeSearchDestination => 'Search destination';

  @override
  String get homeBookRide => 'Book a ride';

  @override
  String get homeRecentRides => 'Recent rides';

  @override
  String get homeNoRecentRides => 'You have no recent rides yet.';

  @override
  String get navHome => 'Home';

  @override
  String get navRides => 'Rides';

  @override
  String get navProfile => 'Profile';

  @override
  String get authLoginTitle => 'Welcome back';

  @override
  String get authLoginSubtitle => 'Log in to continue booking rides.';

  @override
  String get authPhoneLabel => 'Phone number';

  @override
  String get authContinue => 'Continue';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get firebaseNotConfigured =>
      'Firebase is not configured yet. Add your project keys via --dart-define to enable live data.';
}
