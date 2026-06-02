import 'package:fire_chat_app/features/profile/presentation/widgets/bottom_contant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  final List<Map> items = [
    {"title": "Display Name", "subTitle": "Jhon Abraham"},
    {"title": "Email Adress", "subTitle": "jhonabraham20@gmail.com"},
    {"title": "Adress", "subTitle": "33 street west subidbazor,sylhet"},
    {"title": "Phone Number", "subTitle": "(320) 555-0104"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff000E08),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
            CircleAvatar(
              radius: 45.r,
              child: Image.asset(
                fit: BoxFit.cover,
                "assets/all/Rectangle 1092 (5).png",
              ),
            ),
            SizedBox(height: 10.h),

            Text(
              "Jhon Abraham",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20.sp,
              ),
            ),
            Text(
              "@jhonabraham",
              style: TextStyle(color: Colors.grey, fontSize: 15.sp),
            ),
            SizedBox(height: 20.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SvgPicture.asset("assets/user_profile/message.svg"),
                SvgPicture.asset("assets/user_profile/video.svg"),
                SvgPicture.asset("assets/user_profile/call.svg"),
                SvgPicture.asset("assets/user_profile/more.svg"),
              ],
            ),
            SizedBox(height: 20.h),

            BottomContant(items: items),
          ],
        ),
      ),
    );
  }
}
