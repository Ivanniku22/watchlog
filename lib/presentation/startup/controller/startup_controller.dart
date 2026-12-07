
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/routes/app_routes.dart';

class StartupController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    checkInitialRoute();
  }

  Future<void> checkInitialRoute() async {
    final prefs = await SharedPreferences.getInstance();

    final hasSeenOnboarding =
        prefs.getBool('hasSeenOnboarding') ?? false;

    if (!hasSeenOnboarding) {
      Get.offAllNamed(AppRoutes.onboarding);
      return;
    }

    final user = await FirebaseAuth.instance.authStateChanges().first;
    if (user != null) {
      Get.offAllNamed(AppRoutes.shows);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
