import 'package:fire_chat_app/core/utils/style/app_style.dart';
import 'package:fire_chat_app/core/widgets/custom_button.dart';
import 'package:fire_chat_app/features/Auth/presentation/screens/sign_up_screen.dart';
import 'package:fire_chat_app/features/onBoarding/presentation/widgets/logo_onboarding.dart';
import 'package:fire_chat_app/features/onBoarding/presentation/widgets/onboarding_rich_text.dart';
import 'package:fire_chat_app/features/onBoarding/presentation/widgets/opacity_onboarding.dart';
import 'package:fire_chat_app/features/onBoarding/presentation/widgets/or_item.dart';
import 'package:fire_chat_app/features/onBoarding/presentation/widgets/social_media_items.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1A1A1A),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  const OpacityOnboarding(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),
                        const LogoOnboarding(),
                        SizedBox(height: 20.h),

                        const Text(
                          "Connect friends easily & quickly",
                          style: AppStyle.font68whiteBold,
                        ),
                        SizedBox(height: 20.h),

                        const Text(
                          "Our chat app is the perfect way to stay connected with friends and family.",
                          style: AppStyle.font18greyMedium,
                        ),
                        SizedBox(height: 30.h),
                        const SocialMediaItems(),
                        SizedBox(height: 20.h),
                        const OrItem(),
                        SizedBox(height: 20.h),
                        CustomButton(
                          backgroundColor: Colors.white,
                          textColor: Colors.black,
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) {
                                  return SignUpScreen();
                                },
                              ),
                            );
                          },
                          widget: const Text(
                            "Sign up with in mail",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 40.h),
                        const OnboardingRichText(),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
