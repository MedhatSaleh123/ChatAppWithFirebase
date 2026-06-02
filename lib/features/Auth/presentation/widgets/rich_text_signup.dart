import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RichTextSignUp extends StatelessWidget {
  const RichTextSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'Sign up with ',
            style: TextStyle(
              fontWeight: FontWeight.bold,

              fontSize: 22.sp,
              color: Colors.black,
            ),
          ),
          TextSpan(
            text: 'Email',
            style: TextStyle(
              fontSize: 22.sp,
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
        ],
      ),
    );
  }
}
