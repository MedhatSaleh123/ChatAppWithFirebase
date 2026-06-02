import 'package:fire_chat_app/features/home/presentation/widgets/chat_widget.dart';
import 'package:fire_chat_app/features/home/presentation/widgets/header_home_page.dart';
import 'package:fire_chat_app/features/home/presentation/widgets/story_home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff000E08),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const HeaderHomePage(),
              SizedBox(height: 20.h),
              const StoryHomePage(),
              SizedBox(height: 20.h),
              const ChatWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
