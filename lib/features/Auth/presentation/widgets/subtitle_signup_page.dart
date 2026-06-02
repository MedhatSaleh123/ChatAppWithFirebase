import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubTitleSignUpPage extends StatelessWidget {
  const SubTitleSignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: TextAlign.center,
      "Get chatting with friends and family today \n by signing up for our chat app!",
      style: TextStyle(
        fontSize: 15.sp,
        color: Colors.grey,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
