import 'package:get/get.dart';
import 'package:watchlog/presentation/all_movies/bindings/all_movies_binding.dart';
import 'package:watchlog/presentation/all_movies/views/all_movies_view.dart';
import 'package:watchlog/presentation/show_details/bindings/show_details_bindings.dart';
import 'package:watchlog/presentation/show_details/view/show_details_view.dart';

import '../../presentation/all_shows/bindings/all_shows_binding.dart';
import '../../presentation/all_shows/views/all_shows_view.dart';
import '../../presentation/episode_details/bindings/episode_details_binding.dart';
import '../../presentation/episode_details/view/episode_details_view.dart';
import '../../presentation/explore/bindings/explore_binding.dart';
import '../../presentation/explore/view/explore.dart';
import '../../presentation/login/bindings/login_binding.dart';
import '../../presentation/login/view/login.dart';
import '../../presentation/movie_details/bindings/movie_details_binding.dart';
import '../../presentation/movie_details/views/movie_details_view.dart';
import '../../presentation/movies/bindings/movies_binding.dart';
import '../../presentation/movies/view/movies.dart';
import '../../presentation/onboarding/bindings/onboarding_binding.dart';
import '../../presentation/onboarding/view/onboarding_view.dart';
import '../../presentation/profile/bindings/profile_binding.dart';
import '../../presentation/profile/view/profile.dart';
import '../../presentation/shows/bindings/shows_binding.dart';
import '../../presentation/shows/view/shows_view.dart';
import '../../presentation/startup/bindings/startup_binding.dart';
import '../../presentation/startup/view/startup_view.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = AppRoutes.startup;

  static final routes = [
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.startup,
      page: () => const StartupView(),
      binding: StartupBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const Login(),
      binding: LoginBinding(),
    ),

    GetPage(
      name: AppRoutes.shows,
      page: () => const ShowsView(),
      binding: ShowsBinding(),
    ),

    GetPage(
      name: AppRoutes.movies,
      page: () => const Movies(),
      binding: MoviesBinding(),
    ),
    GetPage(
      name: AppRoutes.explore,
      page: () => const Explore(),
      binding: ExploreBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const Profile(),
      binding: ProfileBinding(),
    ),
    GetPage(
        name: AppRoutes.showDetails,
        page: () => const ShowDetailsView(),
        binding: ShowDetailsBindings(),
        transition: Transition.downToUp,
        transitionDuration: const Duration(milliseconds: 350),
    ),
    GetPage(
      name: AppRoutes.episodeDetails,
      page: () => const EpisodeDetailsView(),
      binding: EpisodeDetailsBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 350),
    ),
    GetPage(
      name: AppRoutes.allShows,
      page: () => const AllShowsView(),
      binding: AllShowsBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 350),
    ),
    GetPage(
      name: AppRoutes.allMovies,
      page: () => const AllMoviesView(),
      binding: AllMoviesBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 350),
    ),
    GetPage(
      name: AppRoutes.movieDetails,
      page: () => const MovieDetailsView(),
      binding: MovieDetailsBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 350),
    ),
  ];
}
