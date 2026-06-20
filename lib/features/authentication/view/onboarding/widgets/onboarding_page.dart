import 'package:flutter/material.dart';
import 'package:store/utils/constants/sizes.dart';
import 'package:store/utils/helpers/helper_functions.dart';

class OnBoardingPage extends StatelessWidget {
  final String image;
  final String onBoardingText;
  final String onBoardingSubText;

  const OnBoardingPage({
    super.key,
    required this.image,
    required this.onBoardingText,
    required this.onBoardingSubText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(TSizes.defaultSpace),
      child: Column(
        children: [
          Image(
            width: ThelperFunctions.screenWidth() * 0.8,
            height: ThelperFunctions.screenHeight() * 0.6,
            image: AssetImage(image),
          ),
          Text(
            onBoardingText,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: TSizes.spaceBtwItems),
          Text(
            onBoardingSubText,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
