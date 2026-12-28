import 'package:blind_buy/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi; // run SQLite on the computer
  });

  late AppDatabase db;

  setUp(() => db = AppDatabase(path: inMemoryDatabasePath));
  tearDown(() => db.close());

  test('the app starts in dark mode', () async {
    final theme = ThemeController(db);
    await theme.init();
    expect(theme.isDark, isTrue);
  });

  test('switching to light mode notifies listeners', () async {
    final theme = ThemeController(db);
    var notified = 0;
    theme.addListener(() => notified++);

    await theme.setDark(false);

    expect(theme.isDark, isFalse);
    expect(notified, 1);
  });

  test('the choice is saved and survives a restart', () async {
    await ThemeController(db).setDark(false);

    final restarted = ThemeController(db);
    await restarted.init();
    expect(restarted.isDark, isFalse);
  });

  test('the light and dark palettes really differ', () {
    expect(AppPalette.light.background, isNot(AppPalette.dark.background));
    expect(AppPalette.light.textPrimary, isNot(AppPalette.dark.textPrimary));
  });

  testWidgets('context.colors follows the theme brightness', (tester) async {
    late AppPalette seen;
    Widget app(Brightness brightness) => MaterialApp(
          theme: buildAppTheme(brightness),
          home: Builder(builder: (context) {
            seen = context.colors;
            return const SizedBox();
          }),
        );

    await tester.pumpWidget(app(Brightness.light));
    expect(seen.background, AppPalette.light.background);

    await tester.pumpWidget(app(Brightness.dark));
    await tester.pumpAndSettle(); // the theme change is animated
    expect(seen.background, AppPalette.dark.background);
  });
}
