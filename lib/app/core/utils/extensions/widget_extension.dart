import 'package:flutter/material.dart';

extension WidgetExtension on Widget {
  SingleChildRenderObjectWidget get toSliver => SliverToBoxAdapter(child: this);
}
