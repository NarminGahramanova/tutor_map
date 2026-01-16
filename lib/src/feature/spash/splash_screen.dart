import 'package:flutter/material.dart';
import 'package:tutotmap/gen/assets.gen.dart';
import 'package:tutotmap/src/theme/app_colors.dart';
import 'package:tutotmap/src/theme/app_typography.dart';
import 'package:tutotmap/src/util/extentions/sized/sized.dart';
import 'package:tutotmap/src/util/widgets/global_text.dart';


class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.instance.blue500,

      body:  Center(
        child: SizedBox(
          height: 200,

          child: Column(
            children: [
              SizedBox(
                height: 93,
                width: 64,
                child:  Image.asset(Assets.icon.appLogo.path),
              ),
              28.verticalSpace,
              AppText("TUTORMAP", )
            ],
          ),
        )
      ),
    );
  }
}
