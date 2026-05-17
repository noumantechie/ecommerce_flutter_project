import 'package:flutter/material.dart';
import 'package:flutterproject/utils/constants/image_strings.dart';
import 'package:flutterproject/utils/constants/sizes.dart';
import 'package:flutterproject/utils/constants/text_strings.dart';

class ALoginHeader extends StatelessWidget {
  const ALoginHeader({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          child: Image(
            image: AssetImage(dark ? AImages.darkAppLogo : AImages.lightAppLogo),
            width: 200,
            height: 130,
            fit: BoxFit.contain,
          ),
        ),
        Text(ATexts.LoginTitle,
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: Asizes.sm),
        Text(ATexts.LoginSubTitle,
            style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
