import 'package:blog_app/main.dart';
import 'package:blog_app/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('headings use Merriweather, body text keeps the default font', () {
    final textTheme = AppTheme.light.textTheme;
    expect(textTheme.headlineSmall?.fontFamily, 'Merriweather');
    expect(textTheme.titleMedium?.fontFamily, 'Merriweather');
    expect(textTheme.bodyMedium?.fontFamily, isNot('Merriweather'));
  });

  testWidgets('app uses the theme', (tester) async {
    await tester.pumpWidget(const MainApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.title, "Blog App");
    expect(app.theme?.colorScheme.brightness, Brightness.light);
    expect(app.darkTheme?.colorScheme.brightness, Brightness.dark);
  });
}
