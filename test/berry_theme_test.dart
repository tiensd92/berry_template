import 'package:berry_template/berry_template.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as mui;

void main() {
  test(
    'lightTheme and darkTheme expose matching Brightness and PDF ColorScheme',
    () {
      final light = BerryTheme.lightTheme;
      final dark = BerryTheme.darkTheme;

      expect(light.brightness, Brightness.light);
      expect(light.colorScheme.brightness, Brightness.light);
      expect(light.colorScheme.primary, const Color(0xFF2196F3));
      expect(light.colorScheme.secondary, const Color(0xFF673AB7));
      expect(light.cardTheme.surfaceTintColor, const Color(0x00000000));

      expect(dark.brightness, Brightness.dark);
      expect(dark.colorScheme.brightness, Brightness.dark);
      expect(dark.colorScheme.primary, const Color(0xFF2196F3));
      expect(dark.colorScheme.secondary, const Color(0xFF673AB7));
      expect(dark.colorScheme.surface, const Color(0xFF212946));
      expect(dark.scaffoldBackgroundColor, const Color(0xFF1A223F));
      expect(dark.appBarTheme.backgroundColor, const Color(0xFF111936));
      expect(dark.cardTheme.surfaceTintColor, const Color(0x00000000));
    },
  );

  test('BerryColors light/dark ladders and Amber-50 hex match PDF tokens', () {
    final light = BerryColors.light();
    final dark = BerryColors.dark();

    expect(BerryPalette.amber50, const Color(0xFFFFF8E1));
    expect(light.shellBg, const Color(0xFFFFFFFF));
    expect(light.canvasBg, const Color(0xFFEEF2F6));
    expect(light.primary, const Color(0xFF2196F3));
    expect(light.primaryLight, const Color(0xFFE3F2FD));
    expect(light.secondaryAccent, const Color(0xFF5E35B1));

    expect(dark.shellBg, const Color(0xFF111936));
    expect(dark.canvasBg, const Color(0xFF1A223F));
    expect(dark.cardBg, const Color(0xFF212946));
    expect(dark.elevatedBg, const Color(0xFF29314F));
    expect(dark.secondaryAccent, const Color(0xFF651FFF));
    expect(dark.lerp(light, 0.5), isA<BerryColors>());
    expect(
      dark.copyWith(primary: const Color(0xFF000000)).primary,
      const Color(0xFF000000),
    );
  });

  test(
    'RemConfig defaults to 1:1 PDF px scale and BerryTextStyles headings use w700',
    () {
      expect(RemConfig.figmaBaseSize, 16.0);
      expect(RemConfig.targetWebBaseSize, 16.0);
      expect(14.toRem, 14.0);
      expect(
        BerryTextStyles.theme(null).headlineSmall?.fontWeight,
        FontWeight.w700,
      );
      expect(
        BerryTextStyles.theme(null).titleLarge?.fontWeight,
        FontWeight.w700,
      );
    },
  );

  testWidgets(
    'context.colors safely falls back to light palette when BerryColors extension is absent',
    (tester) async {
      late BerryColors resolved;
      await tester.pumpWidget(
        mui.MaterialApp(
          theme: mui.ThemeData.light(),
          home: Builder(
            builder: (context) {
              resolved = context.colors;
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(resolved.shellBg, const Color(0xFFFFFFFF));
      expect(resolved.canvasBg, const Color(0xFFEEF2F6));
    },
  );

  testWidgets('BerryBreakpoints helpers classify mobile, tablet, desktop', (
    tester,
  ) async {
    Future<List<bool>> measure(double width) async {
      late List<bool> flags;
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(size: Size(width, 800)),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Builder(
              builder: (c) {
                flags = [c.isMobile, c.isTablet, c.isDesktop];
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );
      return flags;
    }

    expect(await measure(500), [true, false, false]);
    expect(await measure(800), [false, true, false]);
    expect(await measure(1280), [false, false, true]);
  });
}
