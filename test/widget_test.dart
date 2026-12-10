import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taish_gaming/main.dart';
import 'package:taish_gaming/data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('App builds splash and home shell', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const TaishApp());
    await tester.pump();
    expect(find.text('The Unofficial GTA VI Fan Companion'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Leonida Like a Pro'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    // Main shell with 5 tabs and the home screen.
    expect(find.text('Welcome to Taish Gaming'), findsOneWidget);
    expect(find.text('Database'), findsWidgets);
    expect(find.text('Profile'), findsWidgets);
  });

  test('Bundled data matches site counts', () {
    expect(characters.length, 8);
    expect(characters.first.name, 'Lucia Caminos');
    expect(regions.length, 6);
    expect(vehicles.length, 34);
    expect(vehicles.where((v) => !v.example).length, 34);
    expect(weapons.length, 48);
    expect(weapons.where((w) => !w.example).length, 48);
    expect(toolGroups.values.fold<int>(0, (s, l) => s + l.length), 31);
    expect(articles.length, 99);
  });
}
