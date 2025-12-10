import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/shared/custom_text.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              "assets/logo/logo.svg",
              color: AppColors.primary,
              height: 38,
            ),
            Gap(5),
            CustomText(
              text: "Hello, Mohamed Fayed",
              size: 18,
              color: Color(0xff6A6A6A),
            ),
          ],
        ),
        Spacer(),
        CircleAvatar(radius: 31 , backgroundColor: AppColors.primary,child: 
        Icon(CupertinoIcons.person , color: Colors.white,),),
      ],
    );
  }
}
