import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:news_online_c16/core/theme/app_colors.dart';
import 'package:news_online_c16/main.dart';
import 'package:news_online_c16/modules/home/pages/layout_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: ZoomIn(
                  duration: const Duration(seconds: 2),
                  child: Image.asset("assets/logos/news_logo.png")),
            ),
          ),
          Center(
            child: FadeInUp(
                delay: const Duration(seconds: 2),
                onFinish: (direction) {
                  LayoutScreen().navigateReplace();
                },
                child: Image.asset(
                  "assets/logos/route_logo.png",
                  width: 160,
                )),
          ),
        ],
      ),
    );
  }
}
