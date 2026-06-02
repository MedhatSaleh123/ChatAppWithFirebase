import 'package:fire_chat_app/features/calls/presentation/screens/calls_screen.dart';
import 'package:fire_chat_app/features/contacts/presentation/screens/contacts_screen.dart';
import 'package:fire_chat_app/features/home/data/dataSource/local_data_source.dart';
import 'package:fire_chat_app/features/home/presentation/screens/home_screen.dart';
import 'package:fire_chat_app/features/settings/presentation/screens/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EnteryPage extends StatefulWidget {
  const EnteryPage({super.key});

  @override
  State<EnteryPage> createState() => _EnteryPageState();
}

class _EnteryPageState extends State<EnteryPage> {
  int selectedIndex = 0;

  List<Widget> pages = [
    const HomeScreen(),
    const CallsScreen(),
    const ContactsScreen(),
    const SettingScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(6),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = selectedIndex == index;

              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,

                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          color: isSelected ? Colors.teal : Colors.grey,
                          item.icon,
                          height: 30.h,
                        ),
                        SizedBox(height: 6.h),

                        Text(
                          item.label,
                          style: TextStyle(
                            color: isSelected ? Colors.teal : Colors.grey,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
