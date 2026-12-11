import 'dart:math';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:watchlog/presentation/profile/controller/profile_controller.dart';

import '../../../app/routes/app_routes.dart';

class Profile extends GetView<ProfileController>{

  const Profile ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [

          SliverAppBar(
            expandedHeight: 200,
            pinned: false,
            automaticallyImplyLeading: false,
            elevation: 0,
            backgroundColor: Colors.transparent,

            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  // Cover image
                  Positioned.fill(
                    child: Image.network(
                      'https://static.zerochan.net/86.Eighty.Six.full.3740349.jpg',
                      fit: BoxFit.cover,
                      cacheWidth: 900,
                      cacheHeight: 500,
                      filterQuality: FilterQuality.low,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;

                        return Container(
                          color: Colors.grey.shade900,
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: Colors.yellow,
                              strokeWidth: 2,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey.shade900,
                          child: const Center(
                            child: Icon(
                              Icons.image_not_supported_outlined,
                              color: Colors.white54,
                              size: 30,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Slight dark overlay
                  Positioned.fill(
                    child: Container(
                      color: Colors.black.withValues(alpha: 0.5),
                    ),
                  ),

                  // Buttons over the image
                  SafeArea(
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 5,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Bell
                            Container(
                              width: 35,
                              height: 35,
                              decoration: const BoxDecoration(
                                color: Colors.yellow,
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: () {},
                                icon: const Icon(
                                  Icons.notifications_none_outlined,
                                  color: Colors.black,
                                  size: 20,
                                ),
                              ),
                            ),

                            PopupMenuButton<String>(
                              icon: const Icon(
                                Icons.more_horiz,
                                color: Colors.white,
                                size: 25,
                              ),
                              onSelected: (value) {
                                HapticFeedback.lightImpact();
                                if (value == 'signOut') {
                                  controller.signOut();
                                }
                              },
                              itemBuilder: (context) => const [
                                PopupMenuItem(
                                  value: 'signOut',
                                  child: Text('Sign out'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 20,
                        right: 20,
                        bottom: 10,
                      ),
                      child: Obx(() {
                        final user = controller.user.value;
                        final photoUrl = user?.photoUrl;
                        final rawName = user?.name?.trim();
                        final name = (rawName != null && rawName.isNotEmpty)
                            ? rawName
                            : 'WatchLog user';
                        final hasPhoto =
                            photoUrl != null && photoUrl.isNotEmpty;

                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              width: 70,
                              height: 70,
                              padding: const EdgeInsets.all(3),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: ClipOval(
                                child: hasPhoto
                                    ? Image.network(
                                  photoUrl,
                                  width: 64,
                                  height: 64,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return _ProfileAvatarFallback(name: name);
                                  },
                                )
                                    : _ProfileAvatarFallback(name: name),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      side: const BorderSide(
                                        color: Colors.white,
                                        width: 1,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(20),
                                      ),
                                    ),
                                    child: const Text(
                                      'Edit',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Stats Heading
                  Text(
                    'Stats',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),

                  const SizedBox(height: 10),

                  // Episode stats
                  Obx(
                        () => SizedBox(
                      width: 200,
                      child: _buildWatchBox(
                        0,
                        controller.watchedEpisodeCount.value,
                        0,
                        "Episodes Watched",
                        context,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Shows',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      IconButton(
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          Get.toNamed(AppRoutes.allShows);
                        },
                        icon: Icon(
                          Icons.keyboard_arrow_right_outlined,
                          color: Theme.of(context).iconTheme.color,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),


                  // Shows List
                  Obx(() {
                    final shows = controller.addedShows;

                    if (controller.isLoadingShows.value) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    if (shows.isEmpty) {
                      return const SizedBox(
                        height: 100,
                        child: Center(
                          child: Text('No shows added yet'),
                        ),
                      );
                    }

                    return SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: min(shows.length, 6),
                        itemBuilder: (context, index) {
                          final show = shows[index];
                          final posterPath = show['posterPath'];

                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: GestureDetector(
                              onTap: () => controller.openShowDetails(show),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: posterPath != null
                                    ? Image.network(
                                  'https://image.tmdb.org/t/p/w342$posterPath',
                                  fit: BoxFit.cover,
                                  width: 130,
                                  errorBuilder: (context, error, stackTrace) {
                                    return _showPosterFallback();
                                  },
                                )
                                    : _showPosterFallback(),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }),


                  const SizedBox(height: 20),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Movies',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      IconButton(
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          Get.toNamed(AppRoutes.allMovies);
                        },
                        icon: Icon(
                          Icons.keyboard_arrow_right_outlined,
                          color: Theme.of(context).iconTheme.color,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Obx(() {
                    if (controller.isLoadingMovies.value) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    final movies = controller.addedMovies;

                    if (movies.isEmpty) {
                      return const SizedBox(
                        height: 100,
                        child: Center(
                          child: Text('No movies added yet.'),
                        ),
                      );
                    }

                    return SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: min(movies.length, 6),
                        itemBuilder: (context, index) {
                          final movie = movies[index];
                          final posterPath = movie['posterPath'];

                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: GestureDetector(
                              onTap: () => controller.openMovieDetails(movie),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: posterPath != null &&
                                    posterPath.toString().isNotEmpty
                                    ? Image.network(
                                  'https://image.tmdb.org/t/p/w500$posterPath',
                                  width: 130,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const SizedBox(
                                      width: 130,
                                      child: Center(
                                        child: Icon(Icons.broken_image),
                                      ),
                                    );
                                  },
                                )
                                    : const SizedBox(
                                  width: 130,
                                  child: Center(
                                    child: Icon(Icons.movie),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }),


                  const SizedBox(height: 20),

                  // Importing files
                  Obx(() {
                    final importing = controller.isImporting.value;

                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.grey.shade500,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.history_rounded),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Import TV Time History',
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          Text(
                            'Import your previously watched episodes '
                                'from your TV Time CSV export.',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),

                          const SizedBox(height: 16),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: importing
                                  ? null
                                  : controller.importTvTimeData,
                              icon: Icon(
                                importing
                                    ? Icons.hourglass_top
                                    : Icons.upload_file,
                              ),
                              label: Text(
                                importing ? 'Importing...' : 'Import CSV',
                              ),
                            ),
                          ),

                          if (importing) ...[
                            const SizedBox(height: 14),

                            LinearProgressIndicator(
                              value: controller.importProgress.value,
                            ),

                            const SizedBox(height: 8),

                            Text(
                              controller.importStatus.value,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],

                          if (controller.importStatus.value ==
                              'Import completed!') ...[
                            const SizedBox(height: 12),
                            Text(
                              '${controller.importedCount.value} episodes imported',
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '${controller.skippedCount.value} episodes skipped',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),

                            if (controller.skipReasons.isNotEmpty) ...[
                              const SizedBox(height: 12),

                              const Divider(),

                              Text(
                                'Skip breakdown',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),

                              const SizedBox(height: 8),

                              ...controller.skipReasons.entries.map((entry) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          entry.key,
                                          style: Theme.of(context).textTheme.bodySmall,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        entry.value.toString(),
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ],
                          ],
                        ],
                      ),
                    );
                  }),

                ],
              ),
            ),
          ),

          //Footer
          SliverToBoxAdapter(
            child: FutureBuilder<PackageInfo>(
              future: PackageInfo.fromPlatform(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const SizedBox.shrink();
                }

                return Padding(
                  padding: const EdgeInsets.only(
                    top: 12,
                    bottom: 24,
                  ),
                  child: Text(
                    'Watchlog • version ${snapshot.data!.version}',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.color
                          ?.withValues(alpha: 0.5),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }


}



Widget _buildWatchBox(
    int month,
    int day,
    int hours,
    String label,
    BuildContext context,
    ) {
  final isEpisodeCount = label == "Episodes Watched";

  return Column(
    children: [
      // Top box
      Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: Colors.grey.shade500),
        ),
        child: Row(
          children: [
            const IconButton(
              onPressed: null,
              icon: Icon(Icons.live_tv_outlined),
            ),
            const SizedBox(width: 10),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),

      // Bottom box
      Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: Colors.grey.shade500),
        ),
        child: isEpisodeCount
            ? Column(
          children: [
            Text(
              day.toString(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              "Episodes",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        )
            : Padding(
          padding: const EdgeInsets.symmetric(horizontal: 7),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTimeValue(month, "Month", context),
              _buildTimeValue(day, "Day", context),
              _buildTimeValue(hours, "Hours", context),
            ],
          ),
        ),
      ),
    ],
  );
}

Widget _buildTimeValue(
    int value,
    String label,
    BuildContext context,
    ) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        value.toString(),
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      const SizedBox(height: 4),
      Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    ],
  );
}

class _ProfileAvatarFallback extends StatelessWidget {
  const _ProfileAvatarFallback({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return ColoredBox(
      color: Colors.white24,
      child: Center(
        child: Text(
          initial,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

Widget _showPosterFallback() {
  return Container(
    width: 130,
    height: 200,
    color: Colors.grey.shade800,
    child: const Icon(
      Icons.tv,
      color: Colors.white54,
      size: 35,
    ),
  );
}