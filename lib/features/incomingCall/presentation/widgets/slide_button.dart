import 'package:flutter/material.dart';
import 'package:slide_to_act/slide_to_act.dart';

class SlideButton extends StatelessWidget {
  const SlideButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: SlideAction(
        height: 66,
        borderRadius: 40,
        elevation: 0,
        outerColor: Colors.white.withValues(alpha: 0.12),
        innerColor: Colors.white,
        sliderButtonIcon: const Icon(Icons.call, color: Colors.green, size: 28),
        text: 'Slide to Answer',
        textStyle: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        submittedIcon: const Icon(Icons.check, color: Colors.white),
      ),
    );
  }
}
