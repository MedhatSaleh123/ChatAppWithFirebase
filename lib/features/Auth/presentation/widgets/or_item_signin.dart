import 'package:flutter/material.dart';

class OrItemSignIn extends StatelessWidget {
  const OrItemSignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(thickness: 0.5, color: Colors.grey)),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            " OR ",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Expanded(child: Divider(thickness: 0.5, color: Colors.grey)),
      ],
    );
  }
}
