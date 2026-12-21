import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/link.dart';

typedef SpaLinkWidgetBuilder = Widget Function(
  BuildContext context,
  VoidCallback? followLink,
);

class SpaLink extends StatelessWidget {
  /// Path nội bộ, ví dụ: '/manga', '/author/1'
  final String path;

  /// Điều hướng SPA nội bộ (AutoRoute)
  final VoidCallback? onNavigate;

  /// Widget con hoặc builder
  final Widget? child;
  final SpaLinkWidgetBuilder? builder;

  const SpaLink({
    super.key,
    required this.path,
    required this.onNavigate,
    this.child,
    this.builder,
  }) : assert(
         child != null || builder != null,
         'Either child or builder must be provided',
       );

  /// Tạo Absolute URL dựa trên Origin của Web (scheme + host + port)
  Uri get _absoluteUri {
    final cleanPath = path.startsWith('/') ? path : '/$path';
    if (kIsWeb) {
      final origin = Uri.base.origin;
      return Uri.parse('$origin$cleanPath');
    }
    return Uri.parse(cleanPath);
  }

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) {
      if (builder != null) {
        return builder!(context, onNavigate);
      }
      return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: onNavigate,
        child: child,
      );
    }

    return Link(
      uri: _absoluteUri,
      target: LinkTarget.defaultTarget,
      builder: (context, followLink) {
        void handleTap() {
          if (onNavigate != null) {
            onNavigate!();
          } else {
            followLink?.call();
          }
        }

        if (builder != null) {
          return builder!(context, handleTap);
        }

        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: handleTap,
          child: child,
        );
      },
    );
  }
}
