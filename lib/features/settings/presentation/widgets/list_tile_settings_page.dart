import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ListTileSettingsPage extends StatelessWidget {
  const ListTileSettingsPage({
    super.key,
    required this.image,
    required this.text,
    required this.desc,
  });
  final String image;
  final String text;
  final String desc;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Color(0xffF2F8F7),
        radius: 22.r,
        child: SvgPicture.asset(image, fit: BoxFit.cover),
      ),
      title: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16.sp,
          color: Colors.black,
        ),
      ),
      subtitle: Text(desc, style: const TextStyle(color: Colors.grey)),
    );
  }
}
