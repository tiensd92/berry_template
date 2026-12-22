import 'package:material_ui/material_ui.dart';

import '../resources/resources.dart';

class BerryIcon extends StatelessWidget {
  final Widget icon;
  final double? size;

  const BerryIcon(this.icon, {super.key, this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(dimension: size, child: icon);
  }

  factory BerryIcon.search({Key? key}) {
    return BerryIcon(Assets.icons.search.svg(), size: 17);
  }

  factory BerryIcon.arrowDown({Key? key}) {
    return BerryIcon(Assets.icons.arrowDown.svg(), size: 14);
  }
}
