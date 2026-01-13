import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:meditaka/core/const/app_images.dart';
import 'package:meditaka/features/home/presuntation/pages/home.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    )..repeat(reverse: true);

    _animation = Tween<Offset>(begin: Offset(0, -0.013), end: Offset(0, 0.013))
        .animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );

    Future.delayed(Duration(seconds: 4), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(HomePage.route());
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: .expand,
      children: [
        SvgPicture.asset(AppImages.splashScreenBg),
        SlideTransition(
          position: _animation,
          child: Padding(
            padding: const EdgeInsets.all(70),
            child: SvgPicture.asset(AppImages.splashScreenLogo),
          ),
        ),
      ],
    );
  }
}
