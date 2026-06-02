import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddUserButton extends StatelessWidget {
  const AddUserButton({super.key});

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: const OvalDottedBorderOptions(
        color: Colors.grey,
        strokeWidth: 2,
        dashPattern: [6, 4],
      ),
      child: SizedBox(
        width: 70.w,
        height: 70.h,
        child: const Center(
          child: Icon(Icons.add, color: Colors.grey, size: 30),
        ),
      ),
    );
  }
}
