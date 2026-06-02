import 'package:flutter/material.dart';

class ArrowBackIncomingCalls extends StatelessWidget {
  const ArrowBackIncomingCalls({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 40,
      left: 20,
      child: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: const Icon(Icons.arrow_back, color: Colors.white),
      ),
    );
  }
}
