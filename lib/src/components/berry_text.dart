import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';

class BerryText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final BerryColor? color;
  final int? maxLines;

  const BerryText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.color,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    final resolvedColor = color == null
        ? (style?.color ?? context.colors.textPrimary)
        : context.findColor(color!);

    return Text(
      text,
      maxLines: maxLines,
      style: (style ?? BerryTextStyles.bodyMdRegular()).copyWith(
        color: resolvedColor,
      ),
      textAlign: textAlign,
      overflow: maxLines != null ? .ellipsis : null,
    );
  }

  factory BerryText.h2Black(String text, {Key? key, BerryColor? color}) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.h2Black(),
      color: color,
    );
  }

  factory BerryText.h5Bold(String text, {Key? key, BerryColor? color}) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.h5Bold(),
      color: color,
    );
  }

  factory BerryText.h3Bold(String text, {Key? key, BerryColor? color}) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.h3Bold(),
      color: color,
    );
  }

  factory BerryText.bodyMdRegular(
    String text, {
    Key? key,
    BerryColor? color,
    int? maxLines,
  }) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.bodyMdRegular(),
      color: color,
      maxLines: maxLines,
    );
  }

  factory BerryText.bodyMdMedium(
    String text, {
    Key? key,
    BerryColor? color,
    int? maxLines,
  }) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.bodyMdMedium(),
      color: color,
      maxLines: maxLines,
    );
  }

  factory BerryText.bodyLgRegular(
    String text, {
    Key? key,
    BerryColor? color,
    int? maxLines,
  }) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.bodyLgRegular(),
      color: color,
      maxLines: maxLines,
    );
  }

  factory BerryText.bodyLgMedium(String text, {Key? key, BerryColor? color}) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.bodyLgMedium(),
      color: color,
    );
  }

  factory BerryText.h4Bold(String text, {Key? key, BerryColor? color}) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.h4Bold(),
      color: color,
    );
  }

  factory BerryText.mediumH6(
    String text, {
    Key? key,
    BerryColor? color,
    int? maxLines,
  }) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.mediumH6(),
      color: color,
      maxLines: maxLines,
    );
  }

  factory BerryText.bodySmMedium(String text, {Key? key, BerryColor? color}) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.bodySmMedium(),
      color: color,
    );
  }

  factory BerryText.bodySmRegular(
    String text, {
    Key? key,
    BerryColor? color,
    int? maxLines,
  }) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.bodySmRegular(),
      color: color,
      maxLines: maxLines,
    );
  }

  factory BerryText.captionMedium(
    String text, {
    Key? key,
    BerryColor? color,
    int? maxLines,
  }) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.captionMedium(),
      color: color,
      maxLines: maxLines,
    );
  }

  factory BerryText.h1Bold(
    String text, {
    Key? key,
    BerryColor? color,
    int? maxLines,
  }) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.h1Bold(),
      color: color,
      maxLines: maxLines,
    );
  }

  factory BerryText.mediumH3(
    String text, {
    Key? key,
    BerryColor? color,
    int? maxLines,
  }) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.mediumH3(),
      color: color,
      maxLines: maxLines,
    );
  }

  factory BerryText.regularH6(
    String text, {
    Key? key,
    BerryColor? color,
    int? maxLines,
  }) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.regularH6(),
      color: color,
      maxLines: maxLines,
    );
  }

  factory BerryText.regularH5(
    String text, {
    Key? key,
    BerryColor? color,
    int? maxLines,
  }) {
    return BerryText(
      text,
      key: key,
      style: BerryTextStyles.regularH5(),
      color: color,
      maxLines: maxLines,
    );
  }
}
