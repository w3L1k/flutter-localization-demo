// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Flutter localization';

  @override
  String get heading => 'My tasks';

  @override
  String get introduction =>
      'Change the language and explore how the same task count reads in Russian and English.';

  @override
  String get languageLabel => 'Interface language';

  @override
  String get systemLanguage => 'System';

  @override
  String activeLocale(String locale) {
    return 'Active locale — $locale';
  }

  @override
  String get counterLabel => 'Task count';

  @override
  String taskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks',
      one: '$count task',
    );
    return '$_temp0';
  }

  @override
  String get addTask => 'Add a task';

  @override
  String get longTextLabel => 'Long translation';

  @override
  String get longText =>
      'Prepare the Flutter localization report, check the plural forms and rehearse the demo before the presentation.';

  @override
  String get sessionHint =>
      'Language and count are kept for this session. Reloading resets the demo.';
}
