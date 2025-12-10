import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/shared/custom_text.dart';

class OrderDetailsWidget extends StatelessWidget {
  const OrderDetailsWidget({super.key, required this.order, required this.taxex, required this.fees, required this.total});
 final String order , taxex , fees , total;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(10),
        checkoutWidget("order", "$order\$", false, false),
        Gap(10),
        checkoutWidget("Taxes", "$taxex\$", false, false),
        Gap(10),
        checkoutWidget("Delivery fees", "$fees\$", false, false),
        Divider(),
        Gap(10),
        checkoutWidget("Total", "$total\$", true, false),
        Gap(10),
        checkoutWidget("Estimated delivery time :", "15-30 mins", true, true),
      ],
    );
  }
}

Widget checkoutWidget(title, price, isBold, isSmall) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      CustomText(
        text: title,
        fontWeight: isBold ? FontWeight.bold : FontWeight.w400,
        size: isSmall ? 13 : 15,
        color: isBold ? Colors.black : Colors.grey.shade600,
      ),
      CustomText(
        text: price,
        fontWeight: isBold ? FontWeight.bold : FontWeight.w400,
        size: isSmall ? 13 : 15,
        color: isBold ? Colors.black : Colors.grey.shade600,
      ),
    ],
  );
}
