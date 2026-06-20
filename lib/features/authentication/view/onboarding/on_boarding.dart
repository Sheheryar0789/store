import 'package:flutter/material.dart';
import 'package:store/features/authentication/controller/on_boarding_controller.dart';
import 'package:store/features/authentication/view/onboarding/widgets/onboarding_dots.dart';
import 'package:store/features/authentication/view/onboarding/widgets/onboarding_nextbutton.dart';
import 'package:store/features/authentication/view/onboarding/widgets/onboarding_page.dart';
import 'package:store/features/authentication/view/onboarding/widgets/onboarding_skip.dart';
import 'package:store/utils/constants/image_strings.dart';
import 'package:store/utils/constants/text_strings.dart';
import 'package:get/get.dart';

class OnBoardingScreen extends StatelessWidget {
  OnBoardingScreen({super.key});
  
  final controller = Get.put(OnBoardingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              OnBoardingPage(
                image: TImages.onBoardingImage2,
                onBoardingText: TTexts.onBoardingTitle1,
                onBoardingSubText: TTexts.onBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: TImages.onBoardingImage2,
                onBoardingText: TTexts.onBoardingTitle2,
                onBoardingSubText: TTexts.onBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: TImages.onBoardingImage2,
                onBoardingText: TTexts.onBoardingTitle3,
                onBoardingSubText: TTexts.onBoardingSubTitle3,
              ),
            ],
          ),
          OnBoardingSkip(),
          OnBoardingDots(),
          OnBoardingNextButton(),
        ],
      ),
    );
  }
}
