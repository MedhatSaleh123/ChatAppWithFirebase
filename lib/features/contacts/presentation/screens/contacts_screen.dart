import 'package:fire_chat_app/core/widgets/custom_simple_container.dart';
import 'package:fire_chat_app/features/contacts/data/datasource/contacts_local_data_source.dart';
import 'package:fire_chat_app/features/contacts/presentation/widgets/header_contacts_page.dart';
import 'package:fire_chat_app/features/contacts/presentation/widgets/list_tile_contacts_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff000E08),
      body: SafeArea(
        child: Column(
          children: [
            const HeaderContactsPage(),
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
                        "My Contact",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20, bottom: 20),
                      child: Text(
                        "A",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: itemsA.length,
                        itemBuilder: (context, index) {
                          return ListTileContactsPage(
                            image: itemsA[index]["image"],
                            text: itemsA[index]["name"],
                            desc: itemsA[index]["desc"],
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20, bottom: 20),
                      child: Text(
                        "B",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: ListView.builder(
                        itemCount: itemsB.length,
                        itemBuilder: (context, index) {
                          return ListTileContactsPage(
                            image: itemsB[index]["image"],
                            text: itemsB[index]["name"],
                            desc: itemsB[index]["desc"],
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
