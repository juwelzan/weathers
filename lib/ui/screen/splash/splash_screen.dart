import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:weathers/app/controller/splash_conntroller/bloc/splash_bloc.dart';

import 'package:weathers/ui/widget/background/background_widget.dart';
import 'package:weathers/ui/widget/text_glass/text_glass.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundWidget(
        child: Center(
          child: BlocListener<SplashBloc, SplashState>(
            listener: (context, state) {
              if (state.isSplash) {
                context.go("/home");
              }
            },
            child: TextGlass(
              context: context,
              text: "Weather",
              fontSize: 65.sp,
            ),
          ),
        ),
      ),
    );
  }
}
