import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../core/constant/constant.dart';

class SocialButtons extends StatelessWidget {
  final VoidCallback? onGoogleTap;
  final VoidCallback? onFacebookTap;
  final VoidCallback? onAppleTap;

  const SocialButtons({
    super.key,
    this.onGoogleTap,
    this.onFacebookTap,
    this.onAppleTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        spacing: 15,
        children: [
          _socialCircleButton(
            FaIcon(
              FontAwesomeIcons.google,
              color: AppColors.secondary,
              size: 18,
            ),
            onTap: onGoogleTap,
          ),

          _socialCircleButton(
            FaIcon(
              FontAwesomeIcons.facebookF,
              color: AppColors.primary,
              size: 18,
            ),
            onTap: onFacebookTap,
          ),

          _socialCircleButton(
            const Icon(
              Icons.apple,
              color: AppColors.black,
              size: 18,
            ),
            onTap: onAppleTap,
          ),
        ],
      ),
    );
  }

  Widget _socialCircleButton(
      Widget icon, {
        VoidCallback? onTap,
      }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(50),
        child: Container(
          height: 47,
          width: 47,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Center(child: icon),
        ),
      ),
    );
  }
}