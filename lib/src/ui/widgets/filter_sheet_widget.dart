import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/text_button_widget.dart';
import 'package:poke/src/core/constants/app_icons.dart';
import 'package:poke/src/ui/widgets/icon_widget.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:poke/src/core/utils/app_util.dart';
import 'package:get/route_manager.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:get/utils.dart';

class FilterSheetWidget extends StatefulWidget {
  const FilterSheetWidget({
    super.key,
    this.selectedTypes = const [],
    this.onTypes,
  });
  final List<String> selectedTypes;
  final ValueChanged<List<String>>? onTypes;

  @override
  State<FilterSheetWidget> createState() => _FilterSheetWidgetState();
}

class _FilterSheetWidgetState extends State<FilterSheetWidget> {
  List<String> _types = [], _selectedTypes = [];

  @override
  void initState() {
    super.initState();
    _selectedTypes = widget.selectedTypes.map((x) => x).toList();
    _types = [
      "normal",
      "fighting",
      "flying",
      "poison",
      "ground",
      "rock",
      "bug",
      "ghost",
      "steel",
      "fire",
      "water",
      "grass",
      "electric",
      "psychic",
      "ice",
      "dragon",
      "dark",
      "fairy",
      "stellar",
      "shadow",
    ];
  }

  void _onChangeType(String type, bool? value) {
    try {
      if (value == true) {
        final check = _selectedTypes.any((x) => x == type);
        if (!check) _selectedTypes.add(type);
      } else {
        final index = _selectedTypes.indexWhere((x) => x == type);
        if (index >= 0) _selectedTypes.removeAt(index);
      }
    } catch (_) {
    } finally {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width,
      constraints: BoxConstraints(maxHeight: context.height * 0.9),
      decoration: BoxDecoration(
        color: context.color.surface,
        borderRadius: const .vertical(top: .circular(24)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          children: [
            /// SEPARADOR
            SizedBox(height: context.height * .02),
            Center(
              child: Container(
                height: 6,
                width: context.width * .15,
                decoration: BoxDecoration(
                  borderRadius: .circular(50),
                  color: context.color.onSurface.withValues(alpha: 0.1),
                ),
              ),
            ),

            /// HEADER
            SizedBox(height: context.height * .02),
            Padding(
              padding: .symmetric(horizontal: context.width * .06),
              child: TextWidget(
                context.l10n.filter_by_preferences,
                maxLines: 2,
                fontWeight: .w600,
                overflow: .ellipsis,
                style: context.font.titleLarge,
              ),
            ),

            /// BODY
            SizedBox(height: context.height * .01),
            Flexible(
              child: SizedBox(
                width: context.width,
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    left: context.width * .06,
                    right: context.width * .06,
                    top: context.height * .01,
                    bottom: context.height * .01,
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: context.height * .01),
                      _BuildExpanded(
                        title: context.l10n.filter_section_type,
                        open: widget.selectedTypes.isNotEmpty,
                        children: [
                          Divider(
                            height: 1,
                            color: context.color.onSurface.withValues(
                              alpha: 0.1,
                            ),
                          ),
                          SizedBox(height: context.height * .01),
                          ...List.generate(_types.length, (index) {
                            final type = _types[index];
                            final typeData = AppUtil.pokeType(context, type);
                            return _BuildCheckbox(
                              value: _selectedTypes.any(
                                (x) => x == _types[index],
                              ),
                              label: typeData["name"]?.toString() ?? "",
                              onChanged: (value) {
                                return _onChangeType(_types[index], value);
                              },
                            );
                          }),
                        ],
                      ),
                      SizedBox(height: context.height * .01),
                    ],
                  ),
                ),
              ),
            ),

            /// PIE DE PAGINA
            SizedBox(height: context.height * .01),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.width * .06),
              child: Column(
                children: [
                  TextButtonWidget(
                    text: context.l10n.apply,
                    alignment: .center,
                    onTap: () => widget.onTypes?.call(_selectedTypes),
                  ),
                  SizedBox(height: context.height * .015),
                  TextButtonWidget(
                    text: context.l10n.cancel,
                    alignment: .center,
                    color: context.color.onSurface,
                    background: context.color.onSurface.withValues(alpha: 0.1),
                    onTap: Get.back,
                  ),
                ],
              ),
            ),
            SizedBox(height: context.height * .01),
          ],
        ),
      ),
    );
  }
}

class _BuildCheckbox extends StatelessWidget {
  const _BuildCheckbox({
    required this.value,
    required this.label,
    this.onChanged,
  });
  final bool value;
  final String label;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        HapticFeedback.lightImpact();
        return onChanged?.call(!value);
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: TextWidget(
              label,
              maxLines: 1,
              overflow: .ellipsis,
              color: context.color.onSurface.withValues(alpha: 0.7),
            ),
          ),
          Checkbox(
            value: value,
            splashRadius: 0,
            onChanged: (value) {
              HapticFeedback.lightImpact();
              return onChanged?.call(value);
            },
            activeColor: context.color.primary,
            checkColor: context.color.onPrimary,
            side: BorderSide(
              color: context.color.onSurface.withValues(alpha: 0.5),
              width: 1.5,
            ),
            shape: RoundedRectangleBorder(borderRadius: .circular(5)),
          ),
        ],
      ),
    );
  }
}

class _BuildExpanded extends StatefulWidget {
  const _BuildExpanded({
    required this.title,
    required this.children,
    this.open = false,
  });
  final bool open;
  final String title;
  final List<Widget> children;

  @override
  State<_BuildExpanded> createState() => _BuildExpandedState();
}

class _BuildExpandedState extends State<_BuildExpanded> {
  late final ValueNotifier<bool> _open;

  @override
  void initState() {
    super.initState();
    _open = ValueNotifier<bool>(widget.open);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width,
      constraints: BoxConstraints(minHeight: 65),
      decoration: BoxDecoration(
        color: context.color.surface,
        borderRadius: .circular(16),
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          // HEADER
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              _open.value = !_open.value;
            },
            child: Container(
              padding: .zero,
              color: Colors.transparent,
              constraints: BoxConstraints(minHeight: 65),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextWidget(
                      widget.title,
                      maxLines: 2,
                      fontWeight: .w500,
                      overflow: .ellipsis,
                      style: context.font.bodyLarge,
                    ),
                  ),
                  SizedBox(width: context.width * .015),
                  ValueListenableBuilder(
                    valueListenable: _open,
                    builder: (_, value, child) => AnimatedRotation(
                      curve: Curves.ease,
                      duration: const Duration(milliseconds: 400),
                      turns: value ? .5 : 0,
                      child: child,
                    ),
                    child: IconWidget(AppIcon.arrow_down_1),
                  ),
                ],
              ),
            ),
          ),
          // BODY
          ValueListenableBuilder(
            valueListenable: _open,
            child: Column(children: widget.children),
            builder: (_, value, child) => AnimatedCrossFade(
              duration: const Duration(milliseconds: 300),
              sizeCurve: Curves.ease,
              firstChild: Container(),
              secondChild: child ?? Container(),
              crossFadeState: value
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
            ),
          ),
        ],
      ),
    );
  }
}
