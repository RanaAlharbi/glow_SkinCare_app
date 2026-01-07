import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:glow_app/app_colors.dart';

class SocialLinkButtons extends StatelessWidget {
  const SocialLinkButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(onPressed: () {}, icon: Icon(FontAwesomeIcons.google, color: AppColors.lightCream,)),
        IconButton(onPressed: () {}, icon: Icon(FontAwesomeIcons.facebook,color: AppColors.lightCream,)),
        IconButton(onPressed: () {}, icon: Icon(FontAwesomeIcons.apple,color: AppColors.lightCream,)),
      ],
    );
  }
}
