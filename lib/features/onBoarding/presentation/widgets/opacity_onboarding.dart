import 'package:flutter/material.dart';

class OpacityOnboarding extends StatelessWidget {
  const OpacityOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.63,
      child: Image.asset("assets/on_boarding_and_auth/shadow_boarding.png"),
    );
  }
}
