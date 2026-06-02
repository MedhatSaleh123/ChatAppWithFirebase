import 'package:fire_chat_app/features/profile/presentation/widgets/custom_list_tile_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomContant extends StatelessWidget {
  const BottomContant({super.key, required this.items});

  final List<Map<dynamic, dynamic>> items;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40.r),
            topRight: Radius.circular(40.r),
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 20.h),

            Align(
              alignment: Alignment.center,
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              height: 320.h,
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return CustomListTileProfile(
                    title: items[index]["title"],
                    subTitle: items[index]["subTitle"],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Media Shared",
                    style: TextStyle(
                      color: const Color(0xff797C7B),
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                  Text(
                    "View All",
                    style: TextStyle(
                      color: const Color(0xff20A090),
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image.asset(
                  "assets/all/Rectangle 1154.png",
                  fit: BoxFit.cover,
                  width: 100.w,
                ),
                Image.asset(
                  "assets/all/Rectangle 1155.png",
                  fit: BoxFit.cover,
                  width: 100.w,
                ),
                Image.asset(
                  "assets/all/Rectangle 1154.png",
                  fit: BoxFit.cover,
                  width: 100.w,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
