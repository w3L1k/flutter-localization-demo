import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localization_demo/main.dart';
import 'package:flutter_localization_demo/l10n/generated/app_localizations.dart';

void main() {
  test('Russian plural rules include teen exceptions', () async {
    final ru = await AppLocalizations.delegate.load(const Locale('ru'));
    final en = await AppLocalizations.delegate.load(const Locale('en'));
    for (final entry in {
      0: '0 задач',
      1: '1 задача',
      2: '2 задачи',
      5: '5 задач',
      11: '11 задач',
      12: '12 задач',
      14: '14 задач',
      21: '21 задача',
      22: '22 задачи',
      25: '25 задач',
      101: '101 задача',
      111: '111 задач',
    }.entries) {
      expect(ru.taskCount(entry.key), entry.value);
      expect(
        en.taskCount(entry.key),
        '${entry.key} ${entry.key == 1 ? 'task' : 'tasks'}',
      );
    }
  });

  testWidgets('Switching languages retains the counter', (tester) async {
    await tester.pumpWidget(const LocalizationDemo());
    await tester.tap(find.byKey(const ValueKey('language-ru')));
    await tester.pumpAndSettle();
    expect(find.text('1 задача'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('count-5')));
    await tester.pumpAndSettle();
    expect(find.text('5 задач'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('language-en')));
    await tester.pumpAndSettle();
    expect(find.text('5 tasks'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('add-task')));
    await tester.pumpAndSettle();
    expect(find.text('6 tasks'), findsOneWidget);
  });

  testWidgets('System locale, regional matching and English fallback', (
    tester,
  ) async {
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    tester.platformDispatcher.localesTestValue = [const Locale('ru', 'RU')];
    await tester.pumpWidget(const LocalizationDemo());
    await tester.pumpAndSettle();
    expect(find.text('1 задача'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('language-en')));
    await tester.pumpAndSettle();
    expect(find.text('1 task'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('language-system')));
    await tester.pumpAndSettle();
    expect(find.text('1 задача'), findsOneWidget);
    tester.platformDispatcher.localesTestValue = [const Locale('de', 'DE')];
    await tester.pumpAndSettle();
    expect(find.text('1 task'), findsOneWidget);
  });

  testWidgets('Long translations fit narrow screens with enlarged text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 900);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(const LocalizationDemo());
    for (final language in ['ru', 'en']) {
      await tester.tap(find.byKey(ValueKey('language-$language')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('long-text')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, 2000),
      );
      await tester.pumpAndSettle();
    }
  });
}
