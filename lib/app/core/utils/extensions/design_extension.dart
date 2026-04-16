import 'package:flutter/material.dart';

extension DesignExtension on num {
  double w(BuildContext context) => this * MediaQuery.sizeOf(context).width;

  double h(BuildContext context) => this * MediaQuery.sizeOf(context).height;

  SizedBox get verticalSpace => SizedBox(height: toDouble());

  SizedBox get horizontalSpace => SizedBox(width: toDouble());
}
