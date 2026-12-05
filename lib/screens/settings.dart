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
    return Scaffold(
      appBar: AppBar(title: const Text("Einstellungen")),
      body: RadioGroup<String>(
        groupValue: _locale,
        onChanged: (value) => setState(() => _locale = value!),
        child: ListView(
          children: const [
            ListTile(title: Text("Sprache", style: TextStyle(fontWeight: FontWeight.bold))),
            RadioListTile(value: "", title: Text("System")),
            RadioListTile(value: "de", title: Text("Deutsch")),
            RadioListTile(value: "en", title: Text("English")),
          ],
        ),
      ),
    );
  }
}
