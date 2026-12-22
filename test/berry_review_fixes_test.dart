import 'package:berry_template/berry_template.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as mui;

class _FakeItem {
  final int id;
  final String name;
  const _FakeItem(this.id, this.name);
}

void main() {
  testWidgets(
    'Critical 1: filled error/warning surfaces use dark ink on light pastel backgrounds in Dark Mode',
    (tester) async {
      expect(BerryTheme.darkTheme.colorScheme.onError, BerryPalette.slate900);

      await tester.pumpWidget(
        BerryApp(
          themeMode: BerryThemeMode.dark,
          home: BerryScaffold(
            body: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const BerryAlert.error(
                  'Danger',
                  variant: BerryAlertVariant.filled,
                ),
                BerryButton.filled(
                  text: 'Delete',
                  color: .errorFg,
                  onPressed: () {},
                ),
                Builder(
                  builder: (ctx) => BerryButton.filled(
                    text: 'Open Confirm',
                    onPressed: () => BerryAlertDialog.showClearConfirm(
                      ctx,
                      title: 'Confirm',
                      content: 'Sure?',
                      clearAction: 'Clean',
                      confirmColor: .errorFg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      final alertText = tester.widget<Text>(find.text('Danger'));
      expect(alertText.style?.color, BerryPalette.slate900);

      final deleteText = tester.widget<Text>(find.text('Delete'));
      expect(deleteText.style?.color, BerryPalette.slate900);

      await tester.tap(find.text('Open Confirm'));
      await tester.pumpAndSettle();
      final cleanText = tester.widget<Text>(find.text('Clean'));
      expect(cleanText.style?.color, BerryPalette.slate900);
    },
  );

  testWidgets(
    'Critical 2: BerryAutoComplete works with focusNode-only and formats selection via optionDisplayBuilder',
    (tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      _FakeItem? picked;

      await tester.pumpWidget(
        BerryApp(
          themeMode: BerryThemeMode.dark,
          home: BerryScaffold(
            body: BerryAutoComplete<_FakeItem>(
              focusNode: focusNode,
              optionsBuilder: (_) => const [_FakeItem(1, 'One Piece')],
              optionDisplayBuilder: (item) => '#${item.id} ${item.name}',
              onSelected: (item) => picked = item,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(BerryTextField));
      await tester.enterText(find.byType(BerryTextField), 'One');
      await tester.pumpAndSettle();
      await tester.tap(find.text('#1 One Piece'));
      await tester.pumpAndSettle();

      expect(picked?.id, 1);
      expect(find.text('#1 One Piece'), findsOneWidget);
    },
  );

  testWidgets(
    'Critical 3: disabled BerryButton.filled retains visible background in Light Mode',
    (tester) async {
      await tester.pumpWidget(
        const BerryApp(
          themeMode: BerryThemeMode.light,
          home: BerryScaffold(
            body: BerryButton.filled(text: 'Disabled', onPressed: null),
          ),
        ),
      );

      final elevated = tester.widget<mui.ElevatedButton>(
        find.byType(mui.ElevatedButton),
      );
      final bg = elevated.style?.backgroundColor?.resolve({
        WidgetState.disabled,
      });
      expect(bg, isNotNull);
      expect(bg!.a, greaterThan(0));
    },
  );

  testWidgets(
    'Important 2: BerryCard provides Material ancestor for child InkWell/BerrySwitch without Scaffold',
    (tester) async {
      await tester.pumpWidget(
        BerryApp(
          themeMode: BerryThemeMode.dark,
          home: Center(
            child: BerryCard(
              padding: const EdgeInsets.all(BerrySpacing.md),
              child: BerrySwitch(
                value: true,
                label: 'Toggle',
                onChanged: (_) {},
              ),
            ),
          ),
        ),
      );
      expect(find.byType(BerrySwitch), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(BerryCard),
          matching: find.byType(mui.Material),
        ),
        findsAtLeastNWidgets(1),
      );
    },
  );

  testWidgets(
    'Important 3 & 4 & 5: BerryIconButton.listAlt honors color and BerryIcon.add inherits IconTheme',
    (tester) async {
      const customColor = Color(0xFF00C853);
      await tester.pumpWidget(
        BerryApp(
          themeMode: BerryThemeMode.dark,
          home: BerryScaffold(
            body: Column(
              children: [
                BerryIconButton.listAlt(color: customColor, onPressed: () {}),
                const IconTheme(
                  data: IconThemeData(color: customColor),
                  child: BerryIcon.add(),
                ),
              ],
            ),
          ),
        ),
      );

      final listIcon = tester.widget<Icon>(find.byIcon(mui.Icons.list_alt));
      expect(listIcon.color, customColor);

      final svg = tester.widget<SvgPicture>(
        find.descendant(
          of: find.byType(BerryIcon),
          matching: find.byType(SvgPicture),
        ),
      );
      expect(
        svg.colorFilter,
        const ColorFilter.mode(customColor, BlendMode.srcIn),
      );
    },
  );
}
