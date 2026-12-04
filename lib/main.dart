import 'package:flutter/material.dart';

import 'l10n/generated/app_localizations.dart';

void main() => runApp(const LocalizationDemo());

class LocalizationDemo extends StatefulWidget {
  const LocalizationDemo({super.key});

  @override
  State<LocalizationDemo> createState() => _LocalizationDemoState();
}

class _LocalizationDemoState extends State<LocalizationDemo> {
  Locale? _locale;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF176B58)),
        scaffoldBackgroundColor: const Color(0xFFF4F6F2),
        useMaterial3: true,
      ),
      home: TaskPage(
        selectedLanguage: _locale?.languageCode ?? 'system',
        onLanguageChanged: (language) {
          setState(() {
            _locale = language == 'system' ? null : Locale(language);
          });
        },
      ),
    );
  }
}

class TaskPage extends StatefulWidget {
  const TaskPage({
    required this.selectedLanguage,
    required this.onLanguageChanged,
    super.key,
  });

  final String selectedLanguage;
  final ValueChanged<String> onLanguageChanged;

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  int _count = 1;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.heading, style: textTheme.headlineLarge),
                const SizedBox(height: 12),
                Text(l10n.introduction, style: textTheme.bodyLarge),
                const SizedBox(height: 28),
                Text(l10n.languageLabel, style: textTheme.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final option in [
                      ('system', l10n.systemLanguage),
                      ('ru', 'Русский'),
                      ('en', 'English'),
                    ])
                      ChoiceChip(
                        key: ValueKey('language-${option.$1}'),
                        label: Text(option.$2),
                        selected: widget.selectedLanguage == option.$1,
                        onSelected: (_) => widget.onLanguageChanged(option.$1),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.activeLocale(
                    Localizations.localeOf(context).toLanguageTag(),
                  ),
                ),
                const SizedBox(height: 32),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.counterLabel, style: textTheme.titleMedium),
                        const SizedBox(height: 12),
                        Semantics(
                          liveRegion: true,
                          child: Text(
                            l10n.taskCount(_count),
                            key: const ValueKey('task-count'),
                            style: textTheme.displaySmall,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final value in [0, 1, 2, 5, 11, 21, 22, 25])
                              ChoiceChip(
                                key: ValueKey('count-$value'),
                                label: Text('$value'),
                                tooltip: l10n.taskCount(value),
                                selected: _count == value,
                                onSelected: (_) =>
                                    setState(() => _count = value),
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          key: const ValueKey('add-task'),
                          onPressed: () => setState(() => _count++),
                          icon: const Icon(Icons.add),
                          label: Text(l10n.addTask),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Text(l10n.longTextLabel, style: textTheme.titleLarge),
                const SizedBox(height: 12),
                Text(
                  l10n.longText,
                  key: const ValueKey('long-text'),
                  style: textTheme.bodyLarge,
                ),
                const SizedBox(height: 28),
                Text(l10n.sessionHint, style: textTheme.bodySmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
