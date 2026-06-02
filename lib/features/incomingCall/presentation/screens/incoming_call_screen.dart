import 'package:fire_chat_app/features/incomingCall/presentation/widgets/arrow_back_incoming_call.dart';
import 'package:fire_chat_app/features/incomingCall/presentation/widgets/bottom_actions.dart';
import 'package:fire_chat_app/features/incomingCall/presentation/widgets/slide_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IncomingCallScreen extends StatelessWidget {
  const IncomingCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset("assets/all/download (22) 2.png", fit: BoxFit.cover),
          const ArrowBackIncomingCalls(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              child: Column(
                children: [
                  const Spacer(),

                  // User Avatar
                  CircleAvatar(
                    radius: 50.r,
                    child: Image.asset(
                      "assets/all/Ellipse 311.png",
                      fit: BoxFit.cover,
                    ),
                  ),

                  SizedBox(height: 20.h),

                  // Name
                  Text(
                    'Borsha Akther',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),

                  SizedBox(height: 10.h),

                  // Incoming Call Text
                  Text(
                    'Incoming call',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  const Spacer(),

                  // Bottom Actions
                  const BottomActions(),

                  SizedBox(height: 20.h),
                  const SlideButton(),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
