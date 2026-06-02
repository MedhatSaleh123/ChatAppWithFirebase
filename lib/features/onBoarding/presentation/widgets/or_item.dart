import 'package:fire_chat_app/core/utils/style/app_style.dart';
import 'package:flutter/material.dart';

class OrItem extends StatelessWidget {
  const OrItem({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(thickness: .5, color: Colors.white)),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text("OR", style: AppStyle.font16whiteBold),
        ),

        Expanded(child: Divider(thickness: .5, color: Colors.white)),
      ],
    );
  }
}
