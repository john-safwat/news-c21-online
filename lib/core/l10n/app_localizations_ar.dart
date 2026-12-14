// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get enterYourName => 'يرجى إدخال اسمك';

  @override
  String get enterValidName => 'يجب أن يكون الاسم 3 أحرف على الأقل';

  @override
  String get enterYourEmail => 'يرجى إدخال بريدك الإلكتروني';

  @override
  String get enterValidEmail => 'يرجى إدخال بريد إلكتروني صحيح';

  @override
  String get enterYourPassword => 'يرجى إدخال كلمة المرور';

  @override
  String get passwordTooShort => 'يجب أن تكون كلمة المرور 8 أحرف على الأقل';

  @override
  String get passwordWeak =>
      'يجب أن تحتوي كلمة المرور على حرف كبير وحرف صغير ورقم ورمز خاص';

  @override
  String get confirmYourPassword => 'يرجى تأكيد كلمة المرور';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get enterEventTitle => 'يرجى إدخال عنوان الحدث';

  @override
  String get eventTitleTooShort => 'يجب أن يكون عنوان الحدث 3 أحرف على الأقل';

  @override
  String get enterEventDescription => 'يرجى إدخال وصف الحدث';

  @override
  String get eventDescriptionTooShort =>
      'يجب أن يكون وصف الحدث 10 أحرف على الأقل';
}
