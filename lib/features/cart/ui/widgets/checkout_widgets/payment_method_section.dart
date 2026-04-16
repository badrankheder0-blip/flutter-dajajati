import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'checkout_header_container.dart';
import 'payment_method_item.dart';

class PaymentMethodSection extends StatelessWidget {
  const PaymentMethodSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        CheckoutHeaderContainer(title: AppStrings.paymentMethod.tr),
        19.verticalSpace,
        const PaymentMethodItem(),
        36.verticalSpace,
      ],
    );
  }
}
