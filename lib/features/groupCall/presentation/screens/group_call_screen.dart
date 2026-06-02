import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class GroupCallScreen extends StatelessWidget {
  const GroupCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: Stack(
        children: [
          Image.asset("assets/all/Rectangle 1110.png"),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 50.0, horizontal: 25),
            child: Column(
              children: [
                SizedBox(height: 15.h),

                Text(
                  "Meeting with Lora Adom",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 45.sp,
                  ),
                ),
                const CustomListTile(
                  image: 'assets/all/Ellipse 424.png',
                  title: 'Lora Adom',
                  subTitle: 'Meeting organizer',
                ),
                const Spacer(),
                const CustomListTile(
                  image: 'assets/all/Ellipse 425.png',
                  title: 'Dean Ronlado',
                  subTitle: 'Sounds resonable',
                ),
                const CustomListTile(
                  image: 'assets/all/Rectangle 1092 (1).png',
                  title: 'Annel Ellison',
                  subTitle: 'What about our profit',
                ),
                const CustomListTile(
                  image: 'assets/all/Rectangle 1092.png',
                  title: 'John Borino',
                  subTitle: 'What led you to this thought',
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildButton(
                      icon: "assets/video_call/Audio.svg",
                      color: const Color(0xff8C8685),
                    ),
                    _buildButton(
                      icon: "assets/video_call/Volume.svg",
                      color: const Color(0xff8C8685),
                    ),
                    _buildButton(
                      icon: "assets/video_call/Video.svg",
                      color: const Color(0xff8C8685),
                    ),
                    _buildButton(icon: "assets/video_call/message.svg"),
                    _buildButton(icon: "assets/video_call/close.svg"),
                  ],
                ),
                SizedBox(height: 10.h),

                SizedBox(
                  height: 100.h,
                  child: ListView.builder(
                    itemCount: 4,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 20.0, top: 40),
                        child: Image.asset(
                          "assets/all/Ellipse 41${index + 1}.png",
                          width: 70,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton({required String icon, Color? color}) {
    return InkWell(
      onTap: () {},
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: SvgPicture.asset(icon),
      ),
    );
  }
}

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
  });
  final String image;
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image(width: 50, image: AssetImage(image)),
      title: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18.sp,
        ),
      ),
      subtitle: Text(
        subTitle,
        style: TextStyle(color: Colors.white, fontSize: 13.sp),
      ),
    );
  }
}
