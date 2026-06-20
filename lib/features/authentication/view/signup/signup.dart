import 'package:flutter/material.dart';
import 'package:store/common/styles/spacing_style.dart';
import 'package:store/common/widgets/login_signup/form_divider.dart';
import 'package:store/common/widgets/login_signup/social_button.dart';
import 'package:store/features/authentication/view/signup/widgets/TSignUpForm.dart';
import 'package:store/utils/constants/sizes.dart';
import 'package:store/utils/constants/text_strings.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWidthAppBarrHeight,
          child: Column(
            children: [
              //Signup title
              Text(
                TTexts.signupTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              //form
              SignUpForm(),

              //divider
              TFormDivider(dividerText: TTexts.orSignInWith),
              SizedBox(height: TSizes.spaceBtwSections),

              //footer
              TSocialIconButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
