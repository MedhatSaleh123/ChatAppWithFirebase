import 'package:fire_chat_app/features/onBoarding/data/datasource/local_data_source.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SocialMediaItems extends StatelessWidget {
  const SocialMediaItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(images.length, (index) {
        return Container(
          padding: const EdgeInsets.all(6),
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 1),
          ),
          child: SvgPicture.asset(images[index]),
        );
      }),
    );
  }
}
