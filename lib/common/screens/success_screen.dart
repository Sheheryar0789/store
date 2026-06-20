import 'package:flutter/material.dart';
import 'package:store/utils/constants/sizes.dart';
import 'package:store/utils/constants/text_strings.dart';
import 'package:store/utils/helpers/helper_functions.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({
    super.key,
    required this.successImageLight,
    required this.successImageDark,
    required this.successTitle,
    required this.successSubTitle,
    required this.onPressed,
  });

  final String successImageLight;
  final String successImageDark;
  final String successTitle;
  final String successSubTitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final dark = ThelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              Image(
                // image: dark
                //     ? AssetImage(TImages.signUpSuccessDark)
                //     : AssetImage(TImages.signUpSuccesslight),
                image: dark
                    ? AssetImage(successImageDark)
                    : AssetImage(successImageLight),
                width: ThelperFunctions.screenWidth() * 0.6,
              ),

              //email, Title& sub title
              Text(
                successTitle,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBtwItems),
              Text(
                successSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),

              //buttons
              SizedBox(height: TSizes.spaceBtwSections),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed,
                  child: Text(TTexts.continueB),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
