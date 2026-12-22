import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../resources/resources.dart';
import 'berry_text.dart';

enum BerryMessageVariant {
  error,
  success,
  warning,
  information;

  Color get backgroundColor {
    switch (this) {
      case .error:
        return BerryPalette.deepOrange50;
      case .success:
        return BerryPalette.greenA100;
      case .warning:
        return BerryPalette.amber50;
      case .information:
        return BerryPalette.blue50;
    }
  }

  Color get textColor {
    switch (this) {
      case .error:
        return BerryPalette.deepOrange800;
      case .success:
        return BerryPalette.greenA700;
      case .warning:
        return BerryPalette.amber500;
      case .information:
        return BerryPalette.blue500;
    }
  }

  Widget get icon {
    switch (this) {
      case .error:
        return Assets.icons.error.svg();
      case .success:
        return Assets.icons.success.svg();
      case .warning:
        return Assets.icons.warning.svg();
      case .information:
        return Assets.icons.information.svg();
    }
  }
}

class BerryMessage extends StatelessWidget {
  final String message;
  final BerryMessageVariant variant;

  const BerryMessage(this.message, {super.key, this.variant = .information});

  const BerryMessage.error(this.message, {super.key}) : variant = .error;

  const BerryMessage.success(this.message, {super.key}) : variant = .success;

  const BerryMessage.warning(this.message, {super.key}) : variant = .warning;

  const BerryMessage.information(this.message, {super.key})
    : variant = .information;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: variant.backgroundColor,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          variant.icon,
          Flexible(
            child: BerryText(
              message,
              style: BerryTextStyles.bodySmRegular(color: variant.textColor),
            ),
          ),
        ],
      ),
    );
  }
}
