import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WelcomeHeaderSignIn extends StatelessWidget {
  const WelcomeHeaderSignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'Log in',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              decoration: TextDecoration.underline,
              decorationThickness: 8,

              decorationStyle: TextDecorationStyle.double,

              decorationColor: Colors.teal.withValues(
                alpha: 0.5,
              ), // underline size
            ),
          ),
          TextSpan(
            text: ' to Chatbox',
            style: TextStyle(
              fontWeight: FontWeight.bold,

              fontSize: 22.sp,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
