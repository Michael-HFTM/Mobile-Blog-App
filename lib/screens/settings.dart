import 'package:blog_app/theme/theme_mode_scope.dart';
import 'package:material_ui/material_ui.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  // TODO: apply and persist the language. "" = follow system language.
  String _locale = "";

  @override
  Widget build(BuildContext context) {
    final themeMode = ThemeModeScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Einstellungen")),
      body: ListView(
        children: [
          const _SectionTitle("Design"),
          SegmentedButton<ThemeMode>(
            expandedInsets: const EdgeInsets.symmetric(horizontal: 16),
            segments: const [
              ButtonSegment(
                value: ThemeMode.system,
                icon: Icon(Icons.brightness_auto),
                label: Text("System"),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                icon: Icon(Icons.light_mode),
                label: Text("Hell"),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: Icon(Icons.dark_mode),
                label: Text("Dunkel"),
              ),
            ],
            selected: {themeMode.value},
            onSelectionChanged: (selection) => themeMode.value = selection.single,
          ),
          const SizedBox(height: 8),
          const _SectionTitle("Sprache"),
          SegmentedButton<String>(
            expandedInsets: const EdgeInsets.symmetric(horizontal: 16),
            segments: const [
              ButtonSegment(value: "", label: Text("System")),
              ButtonSegment(value: "de", label: Text("Deutsch")),
              ButtonSegment(value: "en", label: Text("English")),
            ],
            selected: {_locale},
            onSelectionChanged: (selection) => setState(() => _locale = selection.single),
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
