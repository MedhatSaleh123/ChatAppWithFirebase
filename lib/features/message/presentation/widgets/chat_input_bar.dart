import 'package:fire_chat_app/features/message/presentation/widgets/pop_up.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatInputBar extends StatelessWidget {
  const ChatInputBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          children: [
            InkWell(
              onTap: () {
                ChatOptionsBottomSheet.show(context);
              },
              child: Image.asset(
                "assets/all/Clip, Attachment.png",
                height: 25.h,
              ),
            ),
            SizedBox(width: 7.w),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Write your message...",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10.w),

            Image.asset("assets/all/camera 01.png", height: 25.h),
            SizedBox(width: 10.w),
            Image.asset("assets/all/microphone.png", height: 25.h),
          ],
        ),
      ),
    );
  }
}


///////////////////////////////
///Row(
//   children: [
//     Expanded(
//       child: TextField(
//         controller: controller,
//       ),
//     ),
//     IconButton(
//       icon: const Icon(Icons.send),
//       onPressed: () {
//         if (controller.text
//             .trim()
//             .isEmpty) {
//           return;
//         }

//         context
//             .read<MessageCubit>()
//             .sendMessage(
//               chatId: widget.chatId,
//               senderId:
//                   widget.currentUserId,
//               text: controller.text,
//             );

//         controller.clear();
//       },
//     )
//   ],
// )