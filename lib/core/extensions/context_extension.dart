import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  double get height => MediaQuery.of(this).size.height;
  double get width => MediaQuery.of(this).size.width;
  EdgeInsets get padding => MediaQuery.paddingOf(this);
  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);

  void unfocus() => FocusManager.instance.primaryFocus?.unfocus();
  void requestFocus(FocusNode node) =>
      FocusManager.instance.primaryFocus?.requestFocus(node);
}
