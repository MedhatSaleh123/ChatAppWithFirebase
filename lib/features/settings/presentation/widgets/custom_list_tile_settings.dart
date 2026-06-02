import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomListTileSettings extends StatelessWidget {
  const CustomListTileSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: ListTile(
        leading: Image.asset("assets/all/Ellipse 307 (2).png"),
        trailing: SvgPicture.asset("assets/setting/qrCode.svg"),
        title: Text(
          "Nazrul Islam",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20.sp,
          ),
        ),
        subtitle: const Text(
          "Never give up 💪",
          style: TextStyle(color: Colors.black),
        ),
      ),
    );
  }
}
