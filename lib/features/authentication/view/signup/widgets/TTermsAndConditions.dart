import 'package:flutter/material.dart';
import 'package:store/utils/constants/colors.dart';
import 'package:store/utils/helpers/helper_functions.dart';

class UserTermsAndConditions extends StatelessWidget {
  const UserTermsAndConditions({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ThelperFunctions.isDarkMode(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Keep the checkbox on the left
        Checkbox(value: true, onChanged: (value) {}),

        // Use Expanded + Text.rich to allow proper wrapping
        Expanded(
          child: Text.rich(
            TextSpan(
              text: 'I agree to ',
              style: Theme.of(context).textTheme.bodySmall,
              children: [
                TextSpan(
                  text: 'Privacy Policy',
                  style: Theme.of(context).textTheme.bodyMedium!.apply(
                    color: dark ? TColors.white : TColors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: dark ? TColors.white : TColors.primary,
                  ),
                  // recognizer: TapGestureRecognizer()
                  //   ..onTap = () {
                  //     // Handle Privacy Policy click here
                  //   },
                ),
                TextSpan(text: ' and '),
                TextSpan(
                  text: 'Terms of Use',
                  style: Theme.of(context).textTheme.bodyMedium!.apply(
                    color: dark ? TColors.white : TColors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: dark ? TColors.white : TColors.primary,
                  ),
                  // recognizer: TapGestureRecognizer()
                  //   ..onTap = () {
                  //     // Handle Terms of Use click here
                  //   },
                ),
                TextSpan(text: '.'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
