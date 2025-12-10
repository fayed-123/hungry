import 'package:flutter/material.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/shared/custom_text.dart';

class CustomAuthButton extends StatelessWidget {
  const CustomAuthButton({super.key, required this.text, this.onTap,  this.color, this.colortext,});
  final Function()? onTap;
  final String text;
  final Color? color;
  final Color? colortext;

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color??Colors.white,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
            color: Colors.white
          )
        ),
        height: 55,
        width: double.infinity,
        child: Center(
          child: CustomText(
            text: text,
            color:colortext?? AppColors.primary,
            fontWeight: FontWeight.w500,
            size: 16,
          ),
        ),
      ),
    );
  }
}
