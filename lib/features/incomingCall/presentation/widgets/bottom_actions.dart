import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BottomActions extends StatelessWidget {
  const BottomActions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _ActionButton(
          icon: "assets/incoming_call/alarm.svg",
          text: 'Remind me',
          color: Color(0xFFE53935),
        ),
        _ActionButton(
          icon: "assets/incoming_call/message.svg",
          text: 'Message',
          color: Color(0xFF1E88E5),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String icon;
  final String text;
  final Color color;

  const _ActionButton({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(icon),
        const SizedBox(height: 12),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
