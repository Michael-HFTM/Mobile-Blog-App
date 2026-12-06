import 'package:blog_app/theme/theme_mode_scope.dart';
import 'package:material_ui/material_ui.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  // UI only: no effect, not persisted yet. "" = follow system language.
  String _locale = "";

  @override
  Widget build(BuildContext context) {
    final themeMode = ThemeModeScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Einstellungen")),
      body: ListView(
        children: [
          const _SectionTitle("Design"),
          RadioGroup<ThemeMode>(
            groupValue: themeMode.value,
            onChanged: (value) => themeMode.value = value!,
            child: const Column(
              children: [
                RadioListTile(value: ThemeMode.system, title: Text("System")),
                RadioListTile(value: ThemeMode.light, title: Text("Hell")),
                RadioListTile(value: ThemeMode.dark, title: Text("Dunkel")),
              ],
            ),
          ),
          const Divider(),
          const _SectionTitle("Sprache"),
          RadioGroup<String>(
            groupValue: _locale,
            onChanged: (value) => setState(() => _locale = value!),
            child: const Column(
              children: [
                RadioListTile(value: "", title: Text("System")),
                RadioListTile(value: "de", title: Text("Deutsch")),
                RadioListTile(value: "en", title: Text("English")),
              ],
            ),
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
