import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/shared/custom_text.dart';

class SpicySlider extends StatefulWidget {
  const SpicySlider({super.key, required this.value, required this.onChanged});
  final double value;
  final ValueChanged<double> onChanged;

  @override
  State<SpicySlider> createState() => _SpicySliderState();
}

class _SpicySliderState extends State<SpicySlider> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset('assets/details/sandwish.png', height: 250),
        Column(
          children: [
            RichText(
              text: TextSpan(
                style: TextStyle(color: Colors.black, fontSize: 14),
                children: [
                  TextSpan(
                    text:
                        "Customize Your Burger\n to Your Tastes. Ultimate\n Experience\n\n",
                  ),
                  TextSpan(
                    text: "Spicy",
                    style: TextStyle(
                      fontWeight: FontWeight.w500, fontSize: 16
                    ),
                  ),
                ],
              ),
            ),

            Column(
              children: [
                Slider(
                  activeColor: AppColors.primary,
                  inactiveColor: Colors.grey.shade300,
                  min: 0.0,
                  max: 1.0,
                  value: widget.value,
                  onChanged: widget.onChanged,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: "🥶"),
                Gap(100),
                CustomText(text: "🌶️"),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
