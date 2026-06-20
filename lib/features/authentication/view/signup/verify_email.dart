import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:store/common/screens/success_screen.dart';
import 'package:store/features/authentication/view/login/login.dart';
import 'package:store/utils/constants/colors.dart';
import 'package:store/utils/constants/image_strings.dart';
import 'package:store/utils/constants/sizes.dart';
import 'package:store/utils/constants/text_strings.dart';
import 'package:store/utils/helpers/helper_functions.dart';

class VerifyEmailPage extends StatelessWidget {
  const VerifyEmailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ThelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              Get.offAll(() => LoginScreen());
            },
            icon: Icon(
              CupertinoIcons.clear,
              color: dark ? TColors.white : TColors.dark,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              //image
              Image(
                image: dark
                    ? AssetImage(TImages.signUpSuccessDark)
                    : AssetImage(TImages.signUpSuccesslight),
                width: ThelperFunctions.screenWidth() * 0.6,
              ),
              //email, Title& sub title
              Text(
                TTexts.verifyEmailTitle,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBtwItems),
              Text(
                'support@thisApp.com',
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBtwItems),
              Text(
                TTexts.verifyEmailSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),

              //buttons
              SizedBox(height: TSizes.spaceBtwSections),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(
                      () => SuccessScreen(
                        successImageLight: TImages.signUpSuccesslight,
                        successImageDark: TImages.signUpSuccessDark,
                        successTitle: TTexts.accountCreatedSuccessfully,
                        successSubTitle: TTexts.accountCreatedSubTitle,
                        onPressed: () {
                          Get.to(() => const LoginScreen());
                        },
                      ),
                    );
                  },
                  child: Text(TTexts.continueB),
                ),
              ),
              SizedBox(height: TSizes.spaceBtwItems),
              SizedBox(
                width: double.infinity,
                child: TextButton(onPressed: () {}, child: Text(TTexts.resend)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
