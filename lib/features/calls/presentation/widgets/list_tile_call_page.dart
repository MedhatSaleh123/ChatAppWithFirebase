import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListTileCallsPage extends StatelessWidget {
  const ListTileCallsPage({super.key, required this.image, required this.text});
  final String image;
  final String text;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(radius: 27.r, child: Image.asset(image)),
      title: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20.sp,
          color: Colors.black,
        ),
      ),
      subtitle: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            "assets/all/Call.png",
            width: 20.w,
            height: 20.h,
            fit: BoxFit.cover,
          ),
          const Text("   Today, 09:30 AM"),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Image.asset(
            "assets/all/Call.png",
            width: 30.w,
            height: 30.h,
            fit: BoxFit.cover,
          ),
          SizedBox(width: 7.w),

          Image.asset(
            color: Colors.grey,
            "assets/all/Video.png",
            width: 30.w,
            height: 30.h,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}
