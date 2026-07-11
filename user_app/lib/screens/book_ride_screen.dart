import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../l10n/generated/app_localizations.dart';
import '../services/tts_service.dart';

/// Destination entry screen reached from the "Book Ride" home card.
/// Riders can speak or type their destination; actual ride-matching
/// against Firestore/drivers is wired up in a later phase, so confirming
/// here simply speaks a confirmation and shows a "searching" state, per
/// Phase 2's scope (voice UI shell only).
class BookRideScreen extends StatefulWidget {
  const BookRideScreen({super.key});

  @override
  State<BookRideScreen> createState() => _BookRideScreenState();
}

class _BookRideScreenState extends State<BookRideScreen> {
  final _destinationController = TextEditingController();
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _announce());
    _speech.initialize();
  }

  Future<void> _announce() async {
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.bookRideSubtitle,
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  Future<void> _toggleListening() async {
    if (_isListening) {
      await _speech.stop();
      setState(() => _isListening = false);
      return;
    }
    setState(() => _isListening = true);
    final String languageCode = Localizations.localeOf(context).languageCode;
    await _speech.listen(
      localeId: languageCode == 'ta' ? 'ta_IN' : 'en_IN',
      onResult: (result) {
        setState(() => _destinationController.text = result.recognizedWords);
      },
    );
  }

  Future<void> _confirmBooking() async {
    final l10n = AppLocalizations.of(context)!;
    if (_destinationController.text.trim().isEmpty) {
      await TtsService.instance.speak(
        l10n.bookRideDestinationLabel,
        languageCode: Localizations.localeOf(context).languageCode,
      );
      return;
    }
    setState(() => _isSearching = true);
    await TtsService.instance.speak(
      l10n.bookRideConfirmedSpoken,
      languageCode: Localizations.localeOf(context).languageCode,
    );
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isSearching = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.bookRideConfirmedSpoken)),
    );
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    _speech.stop();
    _destinationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.bookRideTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimens.space16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.bookRideSubtitle,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: AppDimens.space24),
              AppTextField(
                label: l10n.bookRideDestinationLabel,
                controller: _destinationController,
                prefixIcon: Icons.location_on_outlined,
                suffixIcon: Semantics(
                  button: true,
                  label: _isListening
                      ? l10n.authMicListening
                      : l10n.authMicIdle,
                  child: IconButton(
                    icon: Icon(_isListening ? Icons.mic : Icons.mic_none),
                    onPressed: _toggleListening,
                  ),
                ),
              ),
              const SizedBox(height: AppDimens.space24),
              PrimaryButton(
                label: l10n.bookRideConfirm,
                icon: Icons.local_taxi,
                isLoading: _isSearching,
                onPressed: _confirmBooking,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
