import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LogoOnboarding extends StatelessWidget {
  const LogoOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      "assets/on_boarding_and_auth/logo.svg",
      width: 77.w,
      height: 19.2.h,
    );
  }
}
