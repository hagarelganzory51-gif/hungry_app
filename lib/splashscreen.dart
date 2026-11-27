import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constant/app_colors.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          Gap(280),
          SvgPicture.asset(
            'assets/logo/logo.svg'
          ),
          Spacer(),
          Image.asset(
            'assets/splash/splash.png',
            
          ),
        ],
      )
    );
  }
}