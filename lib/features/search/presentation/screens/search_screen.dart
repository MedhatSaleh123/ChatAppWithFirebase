import 'package:fire_chat_app/features/search/data/datasource/search_local_data_source.dart';
import 'package:fire_chat_app/features/search/presentation/widgets/custom_text_form_field.dart';
import 'package:fire_chat_app/features/search/presentation/widgets/list_tile_search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const CustomTextFormField(),
              SizedBox(height: 20.h),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 20, bottom: 20),
                      child: Text(
                        "People",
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
                        itemCount: itemsA.length,
                        itemBuilder: (context, index) {
                          return ListTileSearchPage(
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
                        "Group Chat",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: ListView.builder(
                        itemCount: itemsB.length,
                        itemBuilder: (context, index) {
                          return ListTileSearchPage(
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
            ],
          ),
        ),
      ),
    );
  }
}
