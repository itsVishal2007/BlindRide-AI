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
  String get homeWelcomeSpoken =>
      'Home screen. Book a ride, view your rides, emergency S O S, speak instructions, or settings.';

  @override
  String get homeCardBookRide => 'Book Ride';

  @override
  String get homeCardBookRideHint => 'Double tap to book a new ride';

  @override
  String get homeCardMyRides => 'My Rides';

  @override
  String get homeCardMyRidesHint => 'Double tap to view your ride history';

  @override
  String get homeCardSos => 'Emergency SOS';

  @override
  String get homeCardSosHint => 'Double tap to send an emergency alert';

  @override
  String get homeCardSpeakInstructions => 'Speak Instructions';

  @override
  String get homeCardSpeakInstructionsHint =>
      'Double tap to hear how to use this app';

  @override
  String get homeCardSettings => 'Settings';

  @override
  String get homeCardSettingsHint =>
      'Double tap to open language and accessibility settings';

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
  String get authVoicePrompt =>
      'Say or type your 10 digit phone number, then tap continue.';

  @override
  String get authMicIdle => 'Tap the microphone to speak your phone number';

  @override
  String get authMicListening => 'Listening... speak your phone number now';

  @override
  String get authMicUnavailable =>
      'Voice input is not available on this device. Please type your phone number.';

  @override
  String get authPhoneInvalid =>
      'Please enter a valid 10 digit Indian mobile number.';

  @override
  String get otpTitle => 'Verify your number';

  @override
  String otpSubtitle(String phone) {
    return 'Enter the 6 digit code sent to $phone';
  }

  @override
  String get otpDemoModeNotice =>
      'Demo mode: Firebase is not configured yet. Use code 123456.';

  @override
  String get otpBoxesSemanticLabel => '6 digit one time password entry';

  @override
  String get otpVerify => 'Verify';

  @override
  String get otpIncomplete => 'Please enter all 6 digits.';

  @override
  String get otpIncorrect => 'Incorrect code. Please try again.';

  @override
  String get otpSuccessSpoken =>
      'Verified successfully. Opening your home screen.';

  @override
  String get bookRideTitle => 'Book a ride';

  @override
  String get bookRideSubtitle => 'Say or type where you would like to go.';

  @override
  String get bookRideDestinationLabel => 'Destination';

  @override
  String get bookRideConfirm => 'Confirm ride';

  @override
  String get bookRideConfirmedSpoken =>
      'Searching for a nearby driver for your ride.';

  @override
  String get sosTitle => 'Emergency SOS';

  @override
  String get sosSubtitle =>
      'Tap the large red button to alert your emergency contacts and BlindRide support.';

  @override
  String get sosButtonLabel => 'Send emergency alert';

  @override
  String get sosConfirmSpoken => 'Emergency alert sent. Help is on the way.';

  @override
  String get sosCancel => 'Cancel';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguageSection => 'Language / மொழி';

  @override
  String get settingsHighContrast => 'High contrast mode';

  @override
  String get settingsReplayInstructions => 'Replay app instructions';

  @override
  String get settingsReplayFullSpoken =>
      'BlindRide lets you book a ride, view your rides, send an emergency alert, and change settings, all from the home screen. Tap any card to hear it and open it.';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get commonReplayInstructions => 'Replay instructions';

  @override
  String get firebaseNotConfigured =>
      'Firebase is not configured yet. Add your project keys via --dart-define to enable live data.';
}
