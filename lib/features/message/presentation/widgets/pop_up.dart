import 'package:fire_chat_app/features/message/data/data_source/local_data_source.dart';
import 'package:fire_chat_app/features/message/data/models/option_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ChatOptionsBottomSheet {
  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return const _ChatOptionsContent();
      },
    );
  }
}

class _ChatOptionsContent extends StatelessWidget {
  const _ChatOptionsContent();

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      heightFactor: 0.65,
      child: Container(
        padding: const EdgeInsets.only(top: 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 18.h),

              // ================= HEADER =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.close,
                        size: 25,
                        color: Colors.black,
                      ),
                    ),

                    Text(
                      'Share Content',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    return OptionTile1(optionTile: options[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OptionTile1 extends StatelessWidget {
  const OptionTile1({super.key, required this.optionTile});
  final OptionTile optionTile;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 4,
          ),

          onTap: optionTile.onTap,

          leading: CircleAvatar(
            backgroundColor: const Color(0xffF2F8F7),
            radius: 24.r,
            child: SvgPicture.asset(
              colorFilter: const ColorFilter.mode(
                Colors.black45,
                BlendMode.srcIn,
              ),
              optionTile.image,
              height: 20.h,
            ),
          ),

          title: Text(
            optionTile.title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15.sp,
              color: Colors.black,
            ),
          ),

          subtitle: Text(
            optionTile.subTitle,
            style: TextStyle(color: Colors.grey, fontSize: 14.sp),
          ),
        ),
        const Divider(thickness: 0.5),
      ],
    );
  }
}
