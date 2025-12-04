// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContainersWidget extends StatelessWidget {
  final Widget? child;
  final double? height;
  final double? width;
  const ContainersWidget({super.key, this.child, this.height, this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5.sp),
      height: height ?? 200.h,
      width: width ?? 300.w,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),

        border: Border.all(color: Colors.white.withOpacity(0.5), width: 3.w),
        borderRadius: BorderRadius.circular(10.sp),
      ),
      child: child,
    );
  }
}
