// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'BlindRide';

  @override
  String get splashTagline => 'உங்கள் பயணம், சரியான நேரத்தில், எப்போதும்.';

  @override
  String homeGreeting(String name) {
    return 'வணக்கம், $name!';
  }

  @override
  String get homeWhereTo => 'நீங்கள் எங்கு செல்ல விரும்புகிறீர்கள்?';

  @override
  String get homeSearchDestination => 'இலக்கைத் தேடுங்கள்';

  @override
  String get homeBookRide => 'பயணத்தை பதிவு செய்யுங்கள்';

  @override
  String get homeRecentRides => 'சமீபத்திய பயணங்கள்';

  @override
  String get homeNoRecentRides => 'உங்களுக்கு இதுவரை சமீபத்திய பயணங்கள் இல்லை.';

  @override
  String get navHome => 'முகப்பு';

  @override
  String get navRides => 'பயணங்கள்';

  @override
  String get navProfile => 'சுயவிவரம்';

  @override
  String get authLoginTitle => 'மீண்டும் வரவேற்கிறோம்';

  @override
  String get authLoginSubtitle =>
      'பயணங்களைத் தொடர்ந்து பதிவு செய்ய உள்நுழையவும்.';

  @override
  String get authPhoneLabel => 'தொலைபேசி எண்';

  @override
  String get authContinue => 'தொடரவும்';

  @override
  String get commonRetry => 'மீண்டும் முயற்சிக்கவும்';

  @override
  String get commonCancel => 'ரத்து செய்';

  @override
  String get commonLoading => 'ஏற்றுகிறது...';

  @override
  String get firebaseNotConfigured =>
      'Firebase இன்னும் கட்டமைக்கப்படவில்லை. நேரடித் தரவைப் பெற --dart-define மூலம் உங்கள் திட்ட விசைகளைச் சேர்க்கவும்.';
}
