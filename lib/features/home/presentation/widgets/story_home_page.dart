import 'package:fire_chat_app/features/home/data/dataSource/local_data_source.dart';
import 'package:fire_chat_app/features/home/presentation/widgets/story_viewer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoryHomePage extends StatelessWidget {
  const StoryHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SizedBox(
        height: 110.h,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: stories.length,
          itemBuilder: (context, index) {
            final story = stories[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => StoryViewer(story: story)),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: story.seen
                            ? null
                            : const LinearGradient(
                                colors: [Colors.purple, Colors.orange],
                              ),
                        border: story.seen
                            ? Border.all(color: Colors.grey, width: 2.w)
                            : null,
                      ),
                      child: CircleAvatar(
                        radius: 35.r,
                        backgroundImage: AssetImage(story.image),
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      story.name,
                      style: TextStyle(fontSize: 12.sp, color: Colors.white),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
