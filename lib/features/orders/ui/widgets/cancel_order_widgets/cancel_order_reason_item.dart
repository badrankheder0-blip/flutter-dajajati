import 'package:dajajati/features/orders/domain/entities/cancel_reasone_entity.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CancelOrderReasonItem extends StatelessWidget {
  final CancelReasoneEntity item;
  final void Function(CancelReasoneEntity value) onChanged;

  const CancelOrderReasonItem({
    super.key,
    required this.item,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(item),
      child: Container(
        padding: const .all(16),
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: .circular(12),
          border: .all(
            color: Get.theme.colorScheme.tertiaryContainer,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
        ),
        child: Row(
          spacing: 16,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Radio(
                value: item,
                fillColor: .resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return Get.theme.colorScheme.primaryContainer;
                  }
                  return Get.theme.colorScheme.tertiaryFixed;
                }),
              ),
            ),
            Text(
              item.label,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w400,
                fontSize: FontSize.s16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
