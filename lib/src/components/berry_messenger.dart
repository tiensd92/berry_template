import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'berry_message.dart';

class _BerryMessageEntry {
  final String id;
  final Widget child;
  final Duration duration;
  final DateTime createdAt;

  _BerryMessageEntry({
    required this.id,
    required this.child,
    required this.duration,
    required this.createdAt,
  });
}

class BerryMessenger extends StatefulWidget {
  final Widget child;
  final AlignmentGeometry alignment;
  final EdgeInsets padding;
  final int maxMessages;

  const BerryMessenger({
    super.key,
    required this.child,
    this.alignment = Alignment.topRight,
    this.padding = const EdgeInsets.only(top: 24, right: 24),
    this.maxMessages = 5,
  });

  static BerryMessengerState of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<_BerryMessengerScope>();
    assert(scope != null, 'No BerryMessenger found in context.');
    return scope!.state;
  }

  static BerryMessengerState? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_BerryMessengerScope>()
        ?.state;
  }

  @override
  State<BerryMessenger> createState() => BerryMessengerState();
}

class _BerryMessengerScope extends InheritedWidget {
  final BerryMessengerState state;

  const _BerryMessengerScope({required this.state, required super.child});

  @override
  bool updateShouldNotify(_BerryMessengerScope oldWidget) => false;
}

class BerryMessengerState extends State<BerryMessenger> {
  final List<_BerryMessageEntry> _entries = [];
  int _counter = 0;

  void show(Widget message, {Duration duration = const Duration(seconds: 3)}) {
    final id = 'msg_${DateTime.now().millisecondsSinceEpoch}_${++_counter}';
    final entry = _BerryMessageEntry(
      id: id,
      child: message,
      duration: duration,
      createdAt: DateTime.now(),
    );

    setState(() {
      if (_entries.length >= widget.maxMessages) {
        _entries.removeAt(0);
      }
      _entries.add(entry);
    });
  }

  void showSuccess(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    show(BerryMessage.success(message), duration: duration);
  }

  void showError(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    show(BerryMessage.error(message), duration: duration);
  }

  void showWarning(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    show(BerryMessage.warning(message), duration: duration);
  }

  void showInformation(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    show(BerryMessage.information(message), duration: duration);
  }

  void dismiss(String id) {
    final index = _entries.indexWhere((e) => e.id == id);
    if (index != -1) {
      setState(() {
        _entries.removeAt(index);
      });
    }
  }

  void clearAll() {
    setState(() {
      _entries.clear();
    });
  }

  @override
  void dispose() {
    _entries.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _BerryMessengerScope(
      state: this,
      child: Stack(
        children: [
          widget.child,
          Positioned.fill(
            child: SafeArea(
              child: Align(
                alignment: widget.alignment,
                child: Padding(
                  padding: widget.padding,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 470),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      spacing: 8,
                      children: [
                        for (final entry in _entries)
                          _BerryToastItem(
                            key: ValueKey(entry.id),
                            entry: entry,
                            onDismiss: () => dismiss(entry.id),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BerryToastItem extends StatefulWidget {
  final _BerryMessageEntry entry;
  final VoidCallback onDismiss;

  const _BerryToastItem({
    super.key,
    required this.entry,
    required this.onDismiss,
  });

  @override
  State<_BerryToastItem> createState() => _BerryToastItemState();
}

class _BerryToastItemState extends State<_BerryToastItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _offsetAnimation;
  late final Animation<double> _fadeAnimation;
  Timer? _autoDismissTimer;
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0.4, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
    _autoDismissTimer = Timer(widget.entry.duration, _handleDismiss);
  }

  void _handleDismiss() async {
    if (!mounted || _isDismissing) return;
    _isDismissing = true;
    _autoDismissTimer?.cancel();
    try {
      await _controller.reverse();
    } catch (_) {}
    if (mounted) {
      widget.onDismiss();
    }
  }

  @override
  void dispose() {
    _autoDismissTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _offsetAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: GestureDetector(
          onTap: _handleDismiss,
          child: Material(
            color: Colors.transparent,
            elevation: 4,
            borderRadius: BorderRadius.circular(8),
            child: widget.entry.child,
          ),
        ),
      ),
    );
  }
}

extension BerryMessengerContextExt on BuildContext {
  BerryMessengerState get berryMessenger => BerryMessenger.of(this);

  void showBerryMessage(
    Widget message, {
    Duration duration = const Duration(seconds: 3),
  }) => berryMessenger.show(message, duration: duration);

  void showBerrySuccess(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) => berryMessenger.showSuccess(message, duration: duration);

  void showBerryError(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) => berryMessenger.showError(message, duration: duration);

  void showBerryWarning(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) => berryMessenger.showWarning(message, duration: duration);

  void showBerryInfo(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) => berryMessenger.showInformation(message, duration: duration);
}
