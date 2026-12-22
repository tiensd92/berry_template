import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import 'berry_text.dart';
import 'berry_text_field.dart';

class BerryAutoComplete<T extends Object> extends StatefulWidget {
  final String? label;
  final String? hintText;
  final FutureOr<Iterable<T>> Function(TextEditingValue) optionsBuilder;
  final String Function(T)? optionDisplayBuilder;
  final Widget Function(T)? optionViewDisplayBuilder;
  final void Function(T)? onSelected;
  final TextEditingController? controller;
  final FocusNode? focusNode;

  const BerryAutoComplete({
    super.key,
    this.label,
    this.hintText,
    required this.optionsBuilder,
    this.optionDisplayBuilder,
    this.onSelected,
    this.controller,
    this.focusNode,
    this.optionViewDisplayBuilder,
  });

  @override
  State<BerryAutoComplete<T>> createState() => _BerryAutoCompleteState<T>();
}

class _BerryAutoCompleteState<T extends Object>
    extends State<BerryAutoComplete<T>> {
  FocusNode? _internalFocusNode;
  TextEditingController? _internalController;

  FocusNode? get _effectiveFocusNode {
    if (widget.focusNode != null) return widget.focusNode;
    if (widget.controller != null) {
      return _internalFocusNode ??= FocusNode();
    }
    return null;
  }

  TextEditingController? get _effectiveController {
    if (widget.controller != null) return widget.controller;
    if (widget.focusNode != null) {
      return _internalController ??= TextEditingController();
    }
    return null;
  }

  @override
  void didUpdateWidget(covariant BerryAutoComplete<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.focusNode != null || widget.controller == null) {
      _internalFocusNode?.dispose();
      _internalFocusNode = null;
    }
    if (widget.controller != null || widget.focusNode == null) {
      _internalController?.dispose();
      _internalController = null;
    }
  }

  @override
  void dispose() {
    _internalFocusNode?.dispose();
    _internalController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Autocomplete<T>(
      textEditingController: _effectiveController,
      focusNode: _effectiveFocusNode,
      displayStringForOption:
          widget.optionDisplayBuilder ?? RawAutocomplete.defaultStringForOption,
      optionsBuilder: widget.optionsBuilder,
      optionsViewBuilder: (context, onSelected, options) {
        final values = options.toList();
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 4,
            color: colors.cardBg,
            surfaceTintColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(BerryRadii.md),
              side: BorderSide(color: colors.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 240),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: values.length,
                itemBuilder: (context, index) => InkWell(
                  onTap: () => onSelected.call(values[index]),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    child:
                        widget.optionViewDisplayBuilder?.call(values[index]) ??
                        BerryText.bodyMdMedium(
                          widget.optionDisplayBuilder?.call(values[index]) ??
                              values[index].toString(),
                          color: .textHeading,
                        ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
      onSelected: widget.onSelected,
      fieldViewBuilder:
          (context, textEditingController, focusNode, onFieldSubmitted) =>
              BerryTextField(
                label: widget.label,
                hintText: widget.hintText,
                controller: textEditingController,
                onFieldSubmitted: (_) => onFieldSubmitted(),
                focusNode: focusNode,
              ),
    );
  }
}
