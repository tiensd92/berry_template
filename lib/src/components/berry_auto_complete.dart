import 'dart:async';

import 'package:berry_template/berry_template.dart';
import 'package:material_ui/material_ui.dart';

class BerryAutoComplete<T extends Object> extends StatelessWidget {
  final String? label;
  final String? hintText;
  final FutureOr<Iterable<T>> Function(TextEditingValue) optionsBuilder;
  final String Function(T)? optionDisplayBuilder;
  final Widget Function(T)? optionViewDisplayBuilder;
  final void Function(T)? onSelected;
  final TextEditingController? controler;

  const BerryAutoComplete({
    super.key,
    this.label,
    this.hintText,
    required this.optionsBuilder,
    this.optionDisplayBuilder,
    this.onSelected,
    this.controler,
    this.optionViewDisplayBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Autocomplete<T>(
      textEditingController: controler,
      focusNode: controler != null ? FocusNode() : null,
      optionsBuilder: optionsBuilder,
      optionsViewBuilder: (context, onSelected, options) {
        final values = options.toList();
        return ListView.builder(
          itemBuilder: (context, index) => InkWell(
            onTap: () {
              onSelected.call(values[index]);
            },
            child: Container(
              color: context.colors?.bgTextboxBG,
              padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              child:
                  optionViewDisplayBuilder?.call(values[index]) ??
                  BerryText.bodyMdMedium(
                    optionDisplayBuilder?.call(values[index]) ??
                        values[index].toString(),
                    color: .textHeading,
                  ),
            ),
          ),
          itemCount: values.length,
        );
      },
      onSelected: onSelected,
      fieldViewBuilder:
          (context, textEditingController, focusNode, onFieldSubmitted) =>
              BerryTextField(
                label: label,
                hintText: hintText,
                controller: textEditingController,
                onFieldSubmitted: (_) => onFieldSubmitted(),
                focusNode: focusNode,
              ),
    );
  }
}
