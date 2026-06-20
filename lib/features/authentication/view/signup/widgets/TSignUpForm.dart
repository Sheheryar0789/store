import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:store/features/authentication/view/signup/verify_email.dart';
import 'package:store/features/authentication/view/signup/widgets/TTermsAndConditions.dart';
import 'package:store/utils/constants/sizes.dart';
import 'package:store/utils/constants/text_strings.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: TSizes.spaceBtwSections),
        child: Column(
          children: [
            //first and last name
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  //first name
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.user),
                      labelText: TTexts.firstName,
                    ),
                  ),
                ),
                SizedBox(width: TSizes.spaceBtwInputFields),
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.user),
                      labelText: TTexts.lastName,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: TSizes.spaceBtwInputFields),
            //username
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.user_edit),
                labelText: TTexts.username,
              ),
            ),
            SizedBox(height: TSizes.spaceBtwInputFields),
            //email
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.box),
                labelText: TTexts.email,
              ),
            ),
            SizedBox(height: TSizes.spaceBtwInputFields),
            //Phone number
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.call),
                labelText: TTexts.phone,
              ),
            ),
            SizedBox(height: TSizes.spaceBtwInputFields),
            //password
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.password_check),
                labelText: TTexts.password,
                suffixIcon: Icon(Iconsax.eye_slash),
              ),
            ),
            SizedBox(height: TSizes.spaceBtwInputFields),
            //user agreement text
            UserTermsAndConditions(),
            SizedBox(height: TSizes.spaceBtwInputFields),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.to(() => VerifyEmailPage());
                },
                child: Text(TTexts.signup),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
