import 'package:fire_chat_app/core/widgets/custom_button.dart';
import 'package:fire_chat_app/features/createGroup/presentation/widgets/add_user_button.dart';
import 'package:fire_chat_app/features/createGroup/presentation/widgets/header_app_bar.dart';
import 'package:fire_chat_app/features/groupCall/presentation/screens/group_call_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateGroupScreen extends StatelessWidget {
  CreateGroupScreen({super.key});
  final List<String> imagesMembers = [
    "assets/all/Ellipse 427.png",
    "assets/all/Ellipse 430.png",
    "assets/all/Ellipse 432.png",
    "assets/all/Ellipse 434.png",
    "assets/all/Ellipse 427.png",
    "assets/all/Ellipse 434.png",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeaderAppBar(),
                SizedBox(height: 20.h),
                Text(
                  "Group Descriptoin",
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: const Color(0xff797C7B),
                  ),
                ),
                Text(
                  "Make Group for Team Work",
                  style: TextStyle(
                    fontSize: 50.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Row(
                  children: List.generate(2, (index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 20),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(19.r),
                        color: const Color(0xffEDF7F6),
                      ),
                      child: Text(
                        index == 0 ? "Group work" : "Team relationship",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 17.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 20.h),
                Text(
                  "Group Admin",
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: const Color(0xff797C7B),
                  ),
                ),
                SizedBox(height: 20.h),
                const CustomListTile(
                  image: 'assets/all/Ellipse 307 (1).png',
                  title: 'Rashid Khan',
                  subTitle: 'Group Admin',
                ),
                SizedBox(height: 20.h),
                Text(
                  "Invited Members ",
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: const Color(0xff797C7B),
                  ),
                ),
                SizedBox(height: 20.h),
                Wrap(
                  spacing: 10,
                  runSpacing: 15,
                  direction: Axis.horizontal,
                  children: List.generate(7, (index) {
                    return index == 6
                        ? const AddUserButton()
                        : Stack(
                            children: [
                              Image.asset(
                                imagesMembers[index],
                                fit: BoxFit.cover,
                                width: 80.w,
                                height: 80.h,
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  width: 26.w,
                                  height: 26.h,
                                  decoration: BoxDecoration(
                                    color: Colors.grey,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2.w,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    size: 14,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          );
                  }),
                ),
                SizedBox(height: 80.h),
                CustomButton(
                  backgroundColor: const Color(0xff20A090),
                  textColor: Colors.white,
                  onPressed: () {},
                  // text: "Create",
                  widget: Text(
                    "Create",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
