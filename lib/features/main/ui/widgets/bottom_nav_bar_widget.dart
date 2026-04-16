
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/main/controllers/main_controller.dart';
import 'package:dajajati/features/search/controllers/search_controller.dart';
import 'package:dajajati/features/shared/controllers/language_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavItemData {
  final String labelKey; // use .tr
  final String selectedIcon;
  final String icon;

  const NavItemData({
    required this.labelKey,
    required this.selectedIcon,
    required this.icon,
  });
}

class AnimatedBottomNav extends StatefulWidget {
  const AnimatedBottomNav({
    super.key,
    required this.items,
    required this.controller,
    this.onTap,
  });

  final List<NavItemData> items;
  final MainController controller;
  final ValueChanged<int>? onTap;

  @override
  State<AnimatedBottomNav> createState() => _AnimatedBottomNavState();
}

class _AnimatedBottomNavState extends State<AnimatedBottomNav> {
  final _langController = Get.find<LanguageController>();
  late Worker langWorker;
  static const _barHeight = 96.0;
  static const _bubbleSize = 50.0;
  static const _animDuration = Duration(milliseconds: 260);
  static const _curve = Curves.easeOutCubic;

  final _stackKey = GlobalKey();
  late List<GlobalKey> _itemKeys;

  // current target center-x inside the Stack
  double _targetCx = 0;

  @override
  void initState() {
    super.initState();
    _itemKeys = List.generate(widget.items.length, (_) => GlobalKey());
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncBubbleToIndex());
    ever<int>(widget.controller.index, (_) {
      // wait for frame so keys have layout, then measure
      WidgetsBinding.instance.addPostFrameCallback((_) => _syncBubbleToIndex());
    });
    langWorker = ever(_langController.lang, (value) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _syncBubbleToIndex());
    });
  }

  @override
  void didUpdateWidget(covariant AnimatedBottomNav oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items.length != widget.items.length) {
      _itemKeys = List.generate(widget.items.length, (_) => GlobalKey());
      WidgetsBinding.instance.addPostFrameCallback((_) => _syncBubbleToIndex());
    }
  }

  void _syncBubbleToIndex() {
    final stackBox = _stackKey.currentContext?.findRenderObject() as RenderBox?;
    if (stackBox == null) return;

    final selected = widget.controller.index.value.clamp(
      0,
      widget.items.length - 1,
    );

    final itemBox =
        _itemKeys[selected].currentContext?.findRenderObject() as RenderBox?;
    if (itemBox == null) return;

    // item center in global coords
    final itemCenterGlobal = itemBox.localToGlobal(
      itemBox.size.center(Offset.zero),
    );
    // convert to stack local
    final itemCenterInStack = stackBox.globalToLocal(itemCenterGlobal);

    setState(() {
      _targetCx = itemCenterInStack.dx;
    });
  }

  @override
  void dispose() {
    langWorker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      // bottom: false,
      // minimum: .only(bottom: Platform.isIOS ? 20 : 12),
      child: Obx(
        ()=> Column(
          mainAxisSize: .min,
          children: [
            if (widget.controller.index.value == 0 &&
                Get.find<CartController>().products.isNotEmpty)
              InkWell(
                onTap: () => Get.toNamed(AppRoutes.cartRoute),
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                child: Container(
                  color: Get.theme.colorScheme.primary.withAlpha(54),
                  margin: const .only(bottom: 10),
                  padding: const .symmetric(vertical: 8, horizontal: 16),
                  child: Row(
                    spacing: 16,
                    children: [
                      const AppIcon(icon: UiAssets.cart),
                      Expanded(
                        child: Text(
                          AppStrings.youHaveProductsInYourCartDontForgetThem.tr,
                          style: Get.textTheme.titleSmall?.copyWith(
                            fontSize: FontSize.s14,
                            fontWeight: .w700,
                          ),
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios),
                    ],
                  ),
                ),
              ),
            SizedBox(
              height: _barHeight,
              child: Container(
                color: Colors.transparent,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 18),
                child: Obx(() {
                  final selected = widget.controller.index.value.clamp(
                    0,
                    widget.items.length - 1,
                  );

                  // If you want to mirror VISUALLY in RTL, reverse the row order:
                  final visualItems = widget.items;

                  // IMPORTANT: controller index should still refer to logical index.
                  int logicalFromVisual(int visualIndex) => visualIndex;

                  return LayoutBuilder(
                    builder: (context, constraints) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Get.theme.cardColor,
                          borderRadius: .circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Get.theme.shadowColor.withAlpha(50),
                              offset: const Offset(0, 6),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: Stack(
                          key: _stackKey,
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,

                          children: [
                            TweenAnimationBuilder<double>(
                              duration: _animDuration,
                              curve: _curve,
                              tween: Tween<double>(
                                begin: _targetCx == 0
                                    ? constraints.maxWidth / 2
                                    : _targetCx,
                                end: _targetCx == 0
                                    ? constraints.maxWidth / 2
                                    : _targetCx,
                              ),
                              builder: (context, cx, child) {
                                // center bubble on cx
                                return Positioned(
                                  left: cx - (_bubbleSize / 2),
                                  top:
                                      (constraints.maxHeight / 2) -
                                      (_bubbleSize / 2) -
                                      24,
                                  child: child!,
                                );
                              },
                              child: Container(
                                width: _bubbleSize,
                                height: _bubbleSize,
                                decoration: BoxDecoration(
                                  color: Get.theme.colorScheme.primary,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      offset: const Offset(0, 5),
                                      blurRadius: 10,
                                      color: Get.theme.shadowColor.withAlpha(25),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(visualItems.length, (
                                visualIndex,
                              ) {
                                final item = visualItems[visualIndex];
                                final logicalIndex = logicalFromVisual(
                                  visualIndex,
                                );
                                final isSelected = logicalIndex == selected;

                                return Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                    ),
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(16),
                                      splashColor: Colors.transparent,
                                      onTap: () {
                                        widget.controller.setIndex(logicalIndex);
                                        widget.onTap?.call(logicalIndex);
                                        if(logicalIndex == 1) {
                                          final controller = Get.find<ProductSearchController>();
                                          controller.clearSearch();
                                          controller.products.clear();
                                        }

                                        // force measure after tap
                                        WidgetsBinding.instance
                                            .addPostFrameCallback(
                                              (_) => _syncBubbleToIndex(),
                                            );
                                      },
                                      child: SizedBox(
                                        key: _itemKeys[logicalIndex],
                                        height: 64,
                                        child: Center(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              AnimatedContainer(
                                                duration: _animDuration,
                                                curve: _curve,
                                                transform:
                                                    Matrix4.translationValues(
                                                      0,
                                                      isSelected ? -13 : 0,
                                                      0,
                                                    ),
                                                child: SizedBox(
                                                  width: 24,
                                                  height: 24,
                                                  child: AppIcon(
                                                    icon: isSelected
                                                        ? item.selectedIcon
                                                        : item.icon,
                                                    color: isSelected
                                                        ? Get
                                                              .theme
                                                              .colorScheme
                                                              .onSurface
                                                        : Get
                                                              .theme
                                                              .colorScheme
                                                              .tertiaryFixed,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              AnimatedDefaultTextStyle(
                                                duration: _animDuration,
                                                curve: _curve,
                                                style: Get.textTheme.labelSmall!
                                                    .copyWith(
                                                      fontSize: FontSize.s12,
                                                      height: 1.1,
                                                      fontWeight: FontWeight.w700,
                                                      color: isSelected
                                                          ? Get
                                                                .theme
                                                                .colorScheme
                                                                .onSurface
                                                          : Get
                                                                .theme
                                                                .colorScheme
                                                                .tertiaryFixed,
                                                    ),
                                                child: Text(
                                                  item.labelKey.tr,
                                                  textAlign: TextAlign.center,
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
