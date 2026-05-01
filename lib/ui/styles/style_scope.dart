import 'package:flutter/material.dart';

import 'cardmate_style.dart';
import 'style_catalog.dart';

class StyleScope extends InheritedNotifier<ValueNotifier<UiStyleId>> {
  const StyleScope({
    super.key,
    required ValueNotifier<UiStyleId> controller,
    required super.child,
  }) : super(notifier: controller);

  static UiStyleId idOf(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<StyleScope>();
    return scope?.notifier?.value ?? cardmateStyles.first.id;
  }

  static CardmateStyle of(BuildContext context) => styleFor(idOf(context));

  static void setStyle(BuildContext context, UiStyleId id) {
    final scope = context.dependOnInheritedWidgetOfExactType<StyleScope>();
    scope?.notifier?.value = id;
  }
}
