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
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Einstellungen")),
      body: RadioGroup<String>(
        groupValue: _locale,
        onChanged: (value) => setState(() => _locale = value!),
        child: ListView(
          children: [
            ListTile(
              title: Text(
                "Sprache",
                style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary),
              ),
            ),
            const RadioListTile(value: "", title: Text("System")),
            const RadioListTile(value: "de", title: Text("Deutsch")),
            const RadioListTile(value: "en", title: Text("English")),
          ],
        ),
      ),
    );
  }
}
