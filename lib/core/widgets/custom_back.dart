import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomBack extends StatelessWidget implements PreferredSizeWidget {
  const CustomBack({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.of(context).pop();
        },
        child: SvgPicture.asset(
          colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
          "assets/Back.svg",
          height: 30.h,
        ),
      ),
    );
  }
}
