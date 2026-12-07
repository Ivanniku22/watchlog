import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingController extends GetxController {
  final currentPage = 0.obs;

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

  void nextPage() {
    if (currentPage.value < onboardingPages.length - 1) {
      currentPage.value++;
    } else {
      completeOnboarding();
    }
  }

  void skipOnboarding() {
    completeOnboarding();
  }

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenOnboarding', true);

    Get.offAllNamed('/login');
  }
}