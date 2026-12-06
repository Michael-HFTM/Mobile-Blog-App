import 'package:material_ui/material_ui.dart';

// Makes the selected ThemeMode available below MainApp. Widgets that read it
// with ThemeModeScope.of(context) rebuild when it changes.
class ThemeModeScope extends InheritedNotifier<ValueNotifier<ThemeMode>> {
  const ThemeModeScope({
    super.key,
    required ValueNotifier<ThemeMode> super.notifier,
    required super.child,
  });

  static ValueNotifier<ThemeMode> of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ThemeModeScope>()!.notifier!;
}
