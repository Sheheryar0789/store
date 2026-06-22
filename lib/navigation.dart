import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:store/features/shop/view/home/home.dart';
import 'package:store/features/shop/view/profile/profile.dart';
import 'package:store/features/shop/view/store/store.dart';
import 'package:store/features/shop/view/wishlist/wishlist.dart';
import 'package:store/utils/constants/colors.dart';
import 'package:store/utils/helpers/helper_functions.dart';

class NavigationPage extends StatelessWidget {
  const NavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigatorController navController = Get.put(NavigatorController());
    final dark = ThelperFunctions.isDarkMode(context);
    return Scaffold(
      body: Obx(() => navController.screens[navController.selectedCount.value]),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          height: 80,
          elevation: 0,
          selectedIndex: navController.selectedCount.value,
          onDestinationSelected: navController.changeCount,
          backgroundColor: dark ? TColors.dark : TColors.white,
          indicatorColor: dark
              ? TColors.white.withValues(alpha: 0.1)
              : TColors.dark.withValues(alpha: 0.1),

          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
            NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
            NavigationDestination(icon: Icon(Iconsax.heart), label: 'Wishlist'),
            NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class NavigatorController extends GetxController {
  var selectedCount = 0.obs;

  final List<Widget> screens = [
    HomePage(),
    StorePage(),
    WishlistPage(),
    ProfilePage(),
  ];

  void changeCount(int index) {
    selectedCount.value = index;
  }
}
