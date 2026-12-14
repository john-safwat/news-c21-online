// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get enterYourName => 'Please enter your name';

  @override
  String get enterValidName => 'Name must be at least 3 characters';

  @override
  String get enterYourEmail => 'Please enter your email';

  @override
  String get enterValidEmail => 'Please enter a valid email address';

  @override
  String get enterYourPassword => 'Please enter your password';

  @override
  String get passwordTooShort => 'Password must be at least 8 characters';

  @override
  String get passwordWeak =>
      'Password must include uppercase, lowercase, a number, and a special character';

  @override
  String get confirmYourPassword => 'Please confirm your password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get enterEventTitle => 'Please enter an event title';

  @override
  String get eventTitleTooShort => 'Event title must be at least 3 characters';

  @override
  String get enterEventDescription => 'Please enter an event description';

  @override
  String get eventDescriptionTooShort =>
      'Event description must be at least 10 characters';
}
