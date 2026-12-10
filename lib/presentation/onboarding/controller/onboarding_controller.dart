
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../app/routes/app_routes.dart';

class OnboardingController extends GetxController {
  final currentPage = 0.obs;
  final pageController = PageController();

  final List<Map<String, String>> onboardingPages = [
    {
      'title': 'Discover Your Next Favourite',
      'description':
      'Explore TV shows, movies and anime, and find something new to watch.',
    },
    {
      'title': 'Track Every Episode',
      'description':
      'Keep track of watched episodes, seasons and your viewing progress.',
    },
    {
      'title': 'Your Entertainment, Organized',
      'description':
      'Build your personal watchlist and never lose track of what to watch next.',
    },
  ];

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    HapticFeedback.lightImpact();
    if (currentPage.value < onboardingPages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      completeOnboarding();
    }
  }

  void skipOnboarding() {
    HapticFeedback.lightImpact();
    completeOnboarding();
  }

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenOnboarding', true);
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
