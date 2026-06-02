import 'package:fire_chat_app/core/widgets/custom_simple_container.dart';
import 'package:fire_chat_app/features/calls/data/datasource/call_local_data_source.dart';
import 'package:fire_chat_app/features/calls/presentation/widgets/header_calls_page.dart';
import 'package:fire_chat_app/features/calls/presentation/widgets/list_tile_call_page.dart';
import 'package:fire_chat_app/features/groupCall/presentation/screens/group_call_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff000E08),
      body: SafeArea(
        child: Column(
          children: [
            const HeaderCallsPage(),
            SizedBox(height: 20.h),
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40.r),
                    topRight: Radius.circular(40.r),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 15.h),
                    const CustomSimpleContainer(),
                    SizedBox(height: 20.h),

                    Padding(
                      padding: const EdgeInsets.only(left: 20, bottom: 20),
                      child: Text(
                        "Recent",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                        separatorBuilder: (context, index) {
                          return const Divider(thickness: 0.4);
                        },
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) {
                                    return GroupCallScreen();
                                  },
                                ),
                              );
                            },
                            child: ListTileCallsPage(
                              image: items[index]["image"],
                              text: items[index]["name"],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
