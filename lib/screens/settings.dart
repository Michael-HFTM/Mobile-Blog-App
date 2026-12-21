import 'package:blog_app/l10n/app_localizations.dart';
import 'package:blog_app/settings/app_settings.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppSettings>();
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        children: [
          _SectionTitle(l10n.theme),
          SegmentedButton<ThemeMode>(
            expandedInsets: const EdgeInsets.symmetric(horizontal: 16),
            segments: [
              ButtonSegment(
                value: ThemeMode.system,
                icon: const Icon(Icons.brightness_auto),
                label: Text(l10n.system),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                icon: const Icon(Icons.light_mode),
                label: Text(l10n.themeLight),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: const Icon(Icons.dark_mode),
                label: Text(l10n.themeDark),
              ),
            ],
            selected: {settings.themeMode},
            onSelectionChanged: (selection) => settings.setThemeMode(selection.single),
          ),
          const SizedBox(height: 8),
          _SectionTitle(l10n.language),
          SegmentedButton<Locale?>(
            expandedInsets: const EdgeInsets.symmetric(horizontal: 16),
            segments: [
              ButtonSegment(value: null, label: Text(l10n.system)),
              ButtonSegment(value: const Locale("de"), label: Text(l10n.languageGerman)),
              ButtonSegment(value: const Locale("en"), label: Text(l10n.languageEnglish)),
            ],
            selected: {settings.locale},
            onSelectionChanged: (selection) => settings.setLocale(selection.single),
          ),
          const SizedBox(height: 8),
          _SectionTitle(l10n.dataSource),
          SegmentedButton<bool>(
            expandedInsets: const EdgeInsets.symmetric(horizontal: 16),
            segments: [
              ButtonSegment(
                value: false,
                icon: const Icon(Icons.science_outlined),
                label: Text(l10n.sampleData),
              ),
              ButtonSegment(
                value: true,
                icon: const Icon(Icons.cloud_outlined),
                label: Text(l10n.backend),
              ),
            ],
            selected: {settings.useBackend},
            onSelectionChanged: (selection) => settings.setUseBackend(selection.single),
          ),
          if (!settings.useBackend)
            ListTile(
              dense: true,
              leading: const Icon(Icons.info_outline),
              title: Text(l10n.sampleDataHint),
            ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      title: Text(
        text,
        style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary),
      ),
    );
  }
}
