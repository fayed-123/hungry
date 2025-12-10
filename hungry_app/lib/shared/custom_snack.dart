import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/shared/custom_text.dart';

SnackBar customSnack(errorMsg){
  return      SnackBar(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            margin: EdgeInsets.only(bottom: 30, left: 20, right: 20),
            behavior: SnackBarBehavior.floating,
            clipBehavior: Clip.none,
            elevation: 10,
            backgroundColor: Colors.red,
            content: Row(
              children: [
                Icon(CupertinoIcons.info, color: Colors.white),
                Gap(10),
                CustomText(
                  text: errorMsg,
                  color: Colors.white,
                  size: 13,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
          );
}