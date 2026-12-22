import 'package:berry_template/berry_template.dart';
import 'package:flutter_test/flutter_test.dart';

class _StaticPage extends Page<void> {
  final Widget child;
  const _StaticPage({required this.child});

  @override
  Route<void> createRoute(BuildContext context) => PageRouteBuilder<void>(
    settings: this,
    pageBuilder: (_, _, _) => child,
  );
}

class _TestRouterDelegate extends RouterDelegate<Object>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<Object> {
  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      pages: [
        _StaticPage(
          child: BerryScaffold(
            body: Builder(
              builder: (ctx) => BerryButton.filled(
                text: 'Toast',
                onPressed: () => ctx.showBerrySuccess('Saved!'),
              ),
            ),
          ),
        ),
      ],
      onDidRemovePage: (_) {},
    );
  }

  @override
  Future<void> setNewRoutePath(Object configuration) async {}
}

void main() {
  testWidgets(
    'BerryApp.router mounts BerryTheme.darkTheme and BerryMessenger above routed pages',
    (tester) async {
      await tester.pumpWidget(
        BerryApp.router(
          themeMode: BerryThemeMode.dark,
          routerConfig: RouterConfig<Object>(
            routerDelegate: _TestRouterDelegate(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Toast'));
      await tester.pump();
      expect(find.text('Saved!'), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'BerryCard, BerryDivider, BerryLoading, BerryTooltip, and BerryIcon render without material_ui import',
    (tester) async {
      await tester.pumpWidget(
        BerryApp(
          themeMode: BerryThemeMode.dark,
          home: BerryScaffold(
            body: BerryCard(
              padding: const EdgeInsets.all(BerrySpacing.lg),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  BerryTooltip(
                    message: 'Refresh data',
                    child: BerryIcon.refresh(size: 18),
                  ),
                  BerryDivider(),
                  BerryLoading(size: 16),
                  BerryIcon.showChart(size: 18),
                  BerryIcon.notifications(size: 22),
                ],
              ),
            ),
          ),
        ),
      );
      expect(find.byType(BerryCard), findsOneWidget);
      expect(find.byType(BerryDivider), findsOneWidget);
      expect(find.byType(BerryLoading), findsOneWidget);
      expect(find.byType(BerryTooltip), findsOneWidget);
    },
  );
}
