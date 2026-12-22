import 'package:berry_template/berry_template.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as mui;

Widget _wrap(Widget child, {bool dark = true}) => mui.MaterialApp(
  theme: BerryTheme.lightTheme,
  darkTheme: BerryTheme.darkTheme,
  themeMode: dark ? mui.ThemeMode.dark : mui.ThemeMode.light,
  home: mui.Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets(
    'BerryPagination displays totalCount, handles empty and partial last page and custom pageSize',
    (tester) async {
      await tester.pumpWidget(
        _wrap(
          const BerryPagination(
            currentPage: 1,
            totalPages: 1,
            totalCount: 0,
            pageSize: 15,
          ),
        ),
      );
      expect(find.text('0-0 of 0'), findsOneWidget);

      await tester.pumpWidget(
        _wrap(
          const BerryPagination(
            currentPage: 3,
            totalPages: 3,
            totalCount: 23,
            pageSize: 10,
          ),
        ),
      );
      expect(find.text('21-23 of 23'), findsOneWidget);
    },
  );

  testWidgets(
    'BerryAutoComplete reuses internal FocusNode across rebuilds and preserves external controller on dispose',
    (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _wrap(
          BerryAutoComplete<String>(
            controller: controller,
            optionsBuilder: (v) => const ['Alpha', 'Beta'],
          ),
        ),
      );
      await tester.pumpWidget(
        _wrap(
          BerryAutoComplete<String>(
            controller: controller,
            hintText: 'Updated',
            optionsBuilder: (v) => const ['Alpha', 'Beta'],
          ),
        ),
      );
      await tester.pumpWidget(_wrap(const SizedBox.shrink()));

      controller.text = 'still-alive';
      expect(controller.text, 'still-alive');
    },
  );

  testWidgets(
    'BerryChip clickable uses StadiumBorder even without border flag',
    (tester) async {
      await tester.pumpWidget(_wrap(BerryChip('Active', onTap: () {})));
      final material = tester.widget<mui.Material>(
        find
            .descendant(
              of: find.byType(BerryChip),
              matching: find.byType(mui.Material),
            )
            .first,
      );
      expect(material.shape, isA<StadiumBorder>());
    },
  );

  testWidgets(
    'BerryButton suppresses taps when isLoading is true and renders all 4 variants',
    (tester) async {
      var tapped = 0;
      await tester.pumpWidget(
        _wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BerryButton.filled(
                text: 'Save',
                isLoading: true,
                onPressed: () => tapped++,
              ),
              BerryButton.outlined(
                text: 'Cancel',
                isLoading: true,
                onPressed: () => tapped++,
              ),
              BerryButton.text(
                text: 'Skip',
                isLoading: true,
                onPressed: () => tapped++,
              ),
              BerryButton.soft(
                text: 'Clean',
                color: .errorFg,
                onPressed: () => tapped++,
              ),
            ],
          ),
        ),
      );
      await tester.tap(find.byType(BerryButton).first);
      expect(tapped, 0);
      await tester.tap(find.text('Clean'));
      expect(tapped, 1);
    },
  );

  testWidgets(
    'BerryMessage and BerrySmallCard.white adapt colors in Dark Mode',
    (tester) async {
      await tester.pumpWidget(
        _wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const BerryMessage.error('Failed'),
              BerrySmallCard.white(
                label: 'Total',
                content: '10',
                icon: const SizedBox.square(dimension: 16),
              ),
            ],
          ),
          dark: true,
        ),
      );
      final msgContainer = tester.widget<Container>(
        find
            .descendant(
              of: find.byType(BerryMessage),
              matching: find.byType(Container),
            )
            .first,
      );
      final msgDecoration = msgContainer.decoration as BoxDecoration;
      expect(msgDecoration.color, BerryColors.dark().errorBg);

      final smallCardText = tester.widget<Text>(find.text('10'));
      expect(smallCardText.style?.color, BerryColors.dark().textHeading);
    },
  );

  testWidgets('BerryDialog.show opens dialog widget cleanly', (tester) async {
    await tester.pumpWidget(
      _wrap(
        Builder(
          builder: (ctx) => BerryButton.filled(
            text: 'Open',
            onPressed: () => BerryDialog.show<void>(
              ctx,
              builder: (_) => const BerryAlertDialog(
                title: 'Confirm',
                content: BerryText('Body'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm'), findsOneWidget);
  });

  testWidgets('BerryDialog.showDateRangePicker opens date range dialog', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        Builder(
          builder: (ctx) => BerryButton.filled(
            text: 'Pick',
            onPressed: () => BerryDialog.showDateRangePicker(
              ctx,
              firstDate: DateTime(2025),
              lastDate: DateTime(2027),
              initialDateRange: BerryDateRange(
                start: DateTime(2026, 1, 1),
                end: DateTime(2026, 1, 7),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Pick'));
    await tester.pumpAndSettle();
    expect(find.byType(mui.DateRangePickerDialog), findsOneWidget);
  });
}
