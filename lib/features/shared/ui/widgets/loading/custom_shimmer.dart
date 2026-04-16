import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomShimmer extends StatefulWidget {
  const CustomShimmer({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 800),
    this.color,
  });

  factory CustomShimmer.circle({final double size = 50, final Color? color}) =>
      CustomShimmer(
        color: color,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color ?? Get.theme.hintColor.withAlpha(40),
            shape: BoxShape.circle,
          ),
        ),
      );

  factory CustomShimmer.rectangle({
    final double width = 50,
    final double height = 50,
    final double? radius,
    final Color? color,
  }) => CustomShimmer(
    color: color,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color ?? Get.theme.hintColor.withAlpha(40),
        borderRadius: BorderRadius.circular(radius ?? 10),
      ),
    ),
  );

  final Widget child;
  final Duration duration;
  final Color? color;

  @override
  CustomShimmerState createState() => CustomShimmerState();
}

class CustomShimmerState extends State<CustomShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);

    _animation = Tween<double>(
      begin: .5,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(final BuildContext context) => AnimatedBuilder(
    animation: _animation,
    builder: (_, final Widget? child) =>
        Opacity(opacity: _animation.value, child: child),
    child: widget.color != null
        ? ColorFiltered(
            colorFilter: ColorFilter.mode(
              widget.color!.withAlpha((255 * _animation.value).round()),
              BlendMode.srcIn,
            ),
            child: widget.child,
          )
        : widget.child,
  );
}
