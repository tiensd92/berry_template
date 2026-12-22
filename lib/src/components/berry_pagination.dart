import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../resources/resources.dart';
import '../utils/utils.dart';
import 'berry_icon_button.dart';
import 'berry_text.dart';

class BerryPagination extends StatelessWidget {
  final String Function(int)? totalTextBuilder;
  final int currentPage;
  final int totalPages;
  final int totalCount;
  final int pageSize;
  final String itemLabel;
  final ValueChanged<int>? onPageChanged;
  final ValueChanged<int>? onPageSizeChanged;

  const BerryPagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.totalCount,
    this.pageSize = 20,
    this.itemLabel = 'items',
    this.onPageChanged,
    this.onPageSizeChanged,
    this.totalTextBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final startItem = totalCount == 0 ? 0 : (currentPage - 1) * pageSize + 1;
    final endItem = (currentPage * pageSize) > totalCount
        ? totalCount
        : (currentPage * pageSize);

    final pageOptions = [5, 10, 20, 50, 100];
    if (!pageOptions.contains(pageSize)) {
      pageOptions.add(pageSize);
      pageOptions.sort();
    }

    final navigationPages = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BerryText.bodySmRegular('Rows Per Page:', color: .textCaption),
        DropdownButton<int>(
          value: pageSize,
          isExpanded: false,
          isDense: true,
          focusColor: Colors.transparent,
          dropdownColor: context.colors.cardBg,
          padding: EdgeInsets.symmetric(horizontal: 10),
          style: BerryTextStyles.bodyMdMedium(
            color: context.colors.textCaption,
          ),
          iconSize: 10,
          underline: SizedBox.shrink(),
          icon: Assets.icons.down.svg(
            colorFilter: ColorFilter.mode(
              context.colors.textCaption,
              BlendMode.srcIn,
            ),
          ),
          items: pageOptions
              .map(
                (e) => DropdownMenuItem<int>(
                  value: e,
                  child: BerryText.bodyMdMedium(
                    e.toString(),
                    color: .textSecondary,
                  ),
                ),
              )
              .toList(),
          onChanged: (val) {
            if (val != null) {
              onPageSizeChanged?.call(val);
            }
          },
        ),
        SizedBox(width: 20),
        BerryText.bodySmMedium(
          '$startItem-$endItem of $totalCount',
          color: .textPrimary,
        ),
        SizedBox(width: 10),
        BerryIconButton(
          size: 24,
          iconSize: 12,
          icon: Assets.icons.paginationLeft.svg(
            colorFilter: ColorFilter.mode(
              currentPage <= 1
                  ? context.colors.textCaption
                  : context.colors.textSecondary,
              BlendMode.srcIn,
            ),
          ),
          onPressed: currentPage <= 1
              ? null
              : () => onPageChanged?.call(currentPage - 1),
        ),
        SizedBox(width: 10),
        BerryIconButton(
          size: 24,
          iconSize: 12,
          icon: Assets.icons.paginationRight.svg(
            colorFilter: ColorFilter.mode(
              currentPage >= totalPages
                  ? context.colors.textCaption
                  : context.colors.textSecondary,
              BlendMode.srcIn,
            ),
          ),
          onPressed: currentPage >= totalPages
              ? null
              : () => onPageChanged?.call(currentPage + 1),
        ),
      ],
    );

    if (context.isMobile) {
      return Column(
        crossAxisAlignment: .end,
        children: [
          if (totalTextBuilder != null)
            Align(
              alignment: .centerLeft,
              child: BerryText.bodyMdMedium(
                totalTextBuilder?.call(totalCount) ?? '',
                color: .textHeading,
              ),
            ),
          navigationPages,
        ],
      );
    }

    return Row(
      children: [
        if (totalTextBuilder != null)
          BerryText.bodyMdMedium(
            totalTextBuilder?.call(totalCount) ?? '',
            color: .textHeading,
          ),
        const Spacer(),
        navigationPages,
      ],
    );
  }
}
