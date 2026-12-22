import 'package:material_ui/material_ui.dart';

import '../../berry_theme.dart';
import '../../resources/resources.dart';
import 'berry_navigation_item.dart';

class BerryNavigation<T> extends StatelessWidget {
  final List<T> values;
  final Widget Function(T, ValueChanged<T>?)? itemBuilder;
  final T current;
  final ValueChanged<T>? onChange;
  final VoidCallback? onLogout;

  const BerryNavigation({
    super.key,
    required this.values,
    this.itemBuilder,
    required this.current,
    this.onChange,
    this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.shellBg,
      alignment: Alignment.topCenter,
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 7),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                spacing: 4,
                mainAxisSize: MainAxisSize.min,
                children: values
                    .map(
                      (v) =>
                          itemBuilder?.call(v, onChange) ??
                          BerryNavigationItem(
                            isActivated: v == current,
                            label: v.toString(),
                            onChange: () => onChange?.call(v),
                          ),
                    )
                    .toList(),
              ),
            ),
          ),
          if (onLogout != null)
            BerryNavigationItem(
              onChange: onLogout,
              icon: Assets.icons.logout.svg(
                colorFilter: ColorFilter.mode(
                  context.findColor(.textPrimary),
                  BlendMode.srcIn,
                ),
              ),
              activeIcon: Assets.icons.logout.svg(
                colorFilter: ColorFilter.mode(
                  context.findColor(.deepPurple500),
                  BlendMode.srcIn,
                ),
              ),
              label: 'Logout',
            ),
        ],
      ),
    );
  }
}
