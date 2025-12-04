// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class BackgroundWidget extends StatelessWidget {
  final Widget? child;
  final Widget? floatingActionButton;
  const BackgroundWidget({super.key, this.child, this.floatingActionButton});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: floatingActionButton,
      body: Stack(
        children: [
          Container(
            height: double.maxFinite,
            width: double.maxFinite,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topLeft,
                radius: 2.0,
                colors: [
                  Colors.pinkAccent.withOpacity(0.6),
                  Colors.blueAccent.withOpacity(0.6),
                  Colors.purpleAccent.withOpacity(0.5),
                  Colors.cyanAccent.withOpacity(0.4),
                ],
                stops: [0.1, 0.4, 0.7, 1.0],
              ),
            ),
          ),
          Opacity(
            alwaysIncludeSemantics: true,
            opacity: 0.2,
            child: Image.asset(
              "assets/003.png",
              fit: BoxFit.cover,
              colorBlendMode: BlendMode.srcOver,
              height: double.maxFinite,
              width: double.maxFinite,
            ),
          ),

          ?child,
        ],
      ),
    );
  }
}
