import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:store/common/styles/spacing_style.dart';
import 'package:store/common/widgets/login_signup/form_divider.dart';
import 'package:store/common/widgets/login_signup/social_button.dart';
import 'package:store/features/authentication/view/login/widgets/login_form.dart';
import 'package:store/features/authentication/view/login/widgets/login_header.dart';
import 'package:store/utils/constants/sizes.dart';
import 'package:store/utils/constants/text_strings.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWidthAppBarrHeight,
          child: Column(
            children: [
              //logo, title & sub Title
              TLoginHeader(),
              //form
              TLoginForm(),

              //divider
              TFormDivider(dividerText: TTexts.orSignInWith.capitalize!),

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
