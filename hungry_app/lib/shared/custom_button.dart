import 'package:flutter/material.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/shared/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, 
  required this.text, 
  this.onTap,
  this.width,
  this.height,
  this.color,
   this.radis
  });
  final String text;
  final Function()? onTap;
  final double? width;
  final double?height;
  final Color? color;
  final double? radis;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height??50,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: color?? AppColors.primary,
          borderRadius: BorderRadius.circular(radis ?? 10),
        ),
        child: Center(child: CustomText(text: text, color: Colors.white)),
      ),
    );
  }
}
