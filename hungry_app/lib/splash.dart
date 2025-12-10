import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/features/auth/view/login_view.dart';
import 'root.dart'; // replace with your actual Root page

class SplashView extends StatefulWidget { 
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _logoAnimation;

  late AnimationController _imageController;
  late Animation<Offset> _imageAnimation;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    _logoAnimation = CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeInOut,
    );

    _imageController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    _imageAnimation = Tween<Offset>(
      begin: Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _imageController,
      curve: Curves.easeOut,
    ));

    _logoController.forward();
    Future.delayed(Duration(milliseconds: 500), () {
      _imageController.forward();
    });

    Future.delayed(Duration(seconds: 8), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginView()),
      );
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Gap(280),
            FadeTransition(
              opacity: _logoAnimation,
              child: SvgPicture.asset("assets/logo/logo.svg"),
            ),
            Spacer(),
            SlideTransition(
              position: _imageAnimation,
              child: Image.asset("assets/splash/splash.png"),
            ),
          ],
        ),
      ),
    );
  }
}
