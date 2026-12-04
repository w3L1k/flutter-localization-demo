// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Локализация Flutter';

  @override
  String get heading => 'Мои задачи';

  @override
  String get introduction =>
      'Переключите язык и посмотрите, как одно количество задач отображается на русском и английском.';

  @override
  String get languageLabel => 'Язык интерфейса';

  @override
  String get systemLanguage => 'Системный';

  @override
  String activeLocale(String locale) {
    return 'Активная локаль — $locale';
  }

  @override
  String get counterLabel => 'Количество задач';

  @override
  String taskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count задачи',
      many: '$count задач',
      few: '$count задачи',
      one: '$count задача',
    );
    return '$_temp0';
  }

  @override
  String get addTask => 'Добавить задачу';

  @override
  String get longTextLabel => 'Длинный перевод';

  @override
  String get longText =>
      'Подготовить доклад о локализации Flutter-приложения, проверить формы множественного числа и отрепетировать демонстрацию переключения языка перед выступлением.';

  @override
  String get sessionHint =>
      'Язык и количество хранятся в текущем сеансе. Перезагрузка сбрасывает демо.';
}
