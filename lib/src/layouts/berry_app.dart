import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../components/berry_messenger.dart';

enum BerryThemeMode { system, light, dark }

class BerryApp extends StatelessWidget {
  final Widget? home;
  final RouterConfig<Object>? routerConfig;
  final String title;
  final BerryThemeMode themeMode;
  final ThemeData? lightTheme;
  final ThemeData? darkTheme;
  final bool debugShowCheckedModeBanner;
  final TransitionBuilder? builder;
  final bool _isRouter;

  const BerryApp({
    super.key,
    this.home,
    this.title = '',
    this.themeMode = BerryThemeMode.light,
    this.lightTheme,
    this.darkTheme,
    this.debugShowCheckedModeBanner = true,
    this.builder,
  }) : routerConfig = null,
       _isRouter = false;

  const BerryApp.router({
    super.key,
    required this.routerConfig,
    this.title = '',
    this.themeMode = BerryThemeMode.light,
    this.lightTheme,
    this.darkTheme,
    this.debugShowCheckedModeBanner = true,
    this.builder,
  }) : home = null,
       _isRouter = true;

  ThemeMode get _materialThemeMode => switch (themeMode) {
    BerryThemeMode.system => ThemeMode.system,
    BerryThemeMode.light => ThemeMode.light,
    BerryThemeMode.dark => ThemeMode.dark,
  };

  Widget _wrapBuilder(BuildContext context, Widget? child) {
    final content = child ?? const SizedBox.shrink();
    final withMessenger = BerryMessenger(child: content);
    return builder != null ? builder!(context, withMessenger) : withMessenger;
  }

  @override
  Widget build(BuildContext context) {
    final resolvedLight = lightTheme ?? BerryTheme.lightTheme;
    final resolvedDark = darkTheme ?? BerryTheme.darkTheme;

    if (_isRouter) {
      return MaterialApp.router(
        routerConfig: routerConfig,
        title: title,
        theme: resolvedLight,
        darkTheme: resolvedDark,
        themeMode: _materialThemeMode,
        debugShowCheckedModeBanner: debugShowCheckedModeBanner,
        builder: _wrapBuilder,
      );
    }

    return MaterialApp(
      home: home,
      title: title,
      theme: resolvedLight,
      darkTheme: resolvedDark,
      themeMode: _materialThemeMode,
      debugShowCheckedModeBanner: debugShowCheckedModeBanner,
      builder: _wrapBuilder,
    );
  }
}
