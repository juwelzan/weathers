// ignore_for_file: non_constant_identifier_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget TextGlass({
  required BuildContext context,
  String? text,
  double? fontSize,
}) {
  return Text(
    text ?? "text",
    style: Theme.of(context).textTheme.displayLarge!.copyWith(
      textBaseline: TextBaseline.ideographic,
      color: Colors.white.withOpacity(0.29),
      inherit: true,
      fontSize: fontSize ?? 20.sp,
      fontWeight: FontWeight.bold,
      shadows: [
        Shadow(
          color: Colors.white.withOpacity(0.3),
          blurRadius: 15,
          offset: Offset(2, 2),
        ),
        Shadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 50,
          offset: Offset(0, 0),
        ),
      ],
    ),
  );
}
