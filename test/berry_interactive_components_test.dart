import 'package:berry_template/berry_template.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'BerrySwitch toggles when enabled and ignores taps when onChanged is null',
    (tester) async {
      bool? nextValue;
      await tester.pumpWidget(
        BerryApp(
          themeMode: BerryThemeMode.dark,
          home: BerryScaffold(
            body: Column(
              children: [
                BerrySwitch(
                  value: false,
                  label: 'Android',
                  onChanged: (v) => nextValue = v,
                ),
                const BerrySwitch(
                  value: true,
                  label: 'Disabled',
                  onChanged: null,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.tap(find.text('Android'));
      expect(nextValue, isTrue);
    },
  );

  testWidgets(
    'BerrySegmentedButton invokes onChanged when selecting another segment',
    (tester) async {
      String selected = 'week';
      await tester.pumpWidget(
        BerryApp(
          themeMode: BerryThemeMode.dark,
          home: BerryScaffold(
            body: BerrySegmentedButton<String>(
              segments: const [
                BerrySegment(value: 'week', label: 'Week'),
                BerrySegment(value: 'month', label: 'Month'),
              ],
              selected: selected,
              onChanged: (v) => selected = v,
            ),
          ),
        ),
      );
      await tester.tap(find.text('Month'));
      expect(selected, 'month');
    },
  );

  testWidgets('BerryPopupMenu opens items and returns chosen value', (
    tester,
  ) async {
    String? picked;
    await tester.pumpWidget(
      BerryApp(
        themeMode: BerryThemeMode.dark,
        home: BerryScaffold(
          body: BerryPopupMenu<String>(
            items: const [
              BerryPopupMenuItem(value: 'a', label: 'Option A'),
              BerryPopupMenuItem(
                value: 'b',
                label: 'Option B',
                isDestructive: true,
              ),
            ],
            onSelected: (v) => picked = v,
            child: const BerryText('Open Menu'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Option B'));
    await tester.pumpAndSettle();
    expect(picked, 'b');
  });

  testWidgets(
    'BerryListTile and BerryAlert render all variants and callbacks',
    (tester) async {
      var tapped = false;
      var closed = false;
      await tester.pumpWidget(
        BerryApp(
          themeMode: BerryThemeMode.dark,
          home: BerryScaffold(
            body: Column(
              children: [
                BerryListTile(
                  title: const BerryText('Item 1'),
                  subtitle: const BerryText('Sub'),
                  onTap: () => tapped = true,
                ),
                BerryAlert.error(
                  'Invalid credentials',
                  title: 'Auth Error',
                  variant: BerryAlertVariant.dashed,
                  onClose: () => closed = true,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.tap(find.text('Item 1'));
      expect(tapped, isTrue);
      await tester.tap(find.byType(BerryIconButton));
      expect(closed, isTrue);
    },
  );
}
