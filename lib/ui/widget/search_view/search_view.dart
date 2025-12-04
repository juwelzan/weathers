// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.black.withOpacity(0.5)),
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: TextField(
            autofocus: true,
            style: TextStyle(color: Colors.white, fontSize: 18.sp),
            decoration: InputDecoration(
              hintText: "Search City",
              suffixIcon: IconButton(
                onPressed: () {},
                icon: Icon(Icons.search, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
