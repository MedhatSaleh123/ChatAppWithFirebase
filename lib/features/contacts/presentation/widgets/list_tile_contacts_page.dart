import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListTileContactsPage extends StatelessWidget {
  const ListTileContactsPage({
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
      leading: CircleAvatar(radius: 27.r, child: Image.asset(image)),
      title: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20.sp,
          color: Colors.black,
        ),
      ),
      subtitle: Text(desc),
    );
  }
}
