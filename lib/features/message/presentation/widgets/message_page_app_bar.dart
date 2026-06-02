import 'package:fire_chat_app/features/incomingCall/presentation/screens/incoming_call_screen.dart';
import 'package:fire_chat_app/features/videoCall/presentation/screens/video_call_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MessagePageAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MessagePageAppBar({super.key, required this.image, required this.name});
  final String image;
  final String name;
  @override
  Size get preferredSize => const Size.fromHeight(70);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(radius: 25.r, backgroundImage: AssetImage(image)),

              true
                  ? Positioned(
                      right: 2,
                      bottom: 2,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    )
                  : Positioned(
                      right: 2,
                      bottom: 2,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
            ],
          ),
          SizedBox(width: 10.w),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              Text(
                "Active now",
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),

      actions: [
        InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) {
                  return const IncomingCallScreen();
                },
              ),
            );
          },
          child: Image.asset("assets/all/Call (1).png", height: 25.h),
        ),
        SizedBox(width: 10.w),
        InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) {
                  return const VideoCallScreen();
                },
              ),
            );
          },
          child: Image.asset("assets/all/Video.png", height: 25.h),
        ),
        SizedBox(width: 10.w),
      ],
    );
  }
}
