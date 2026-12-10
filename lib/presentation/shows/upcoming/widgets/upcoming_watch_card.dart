
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../data/models/watchlist_models/next_episode.dart';
import '../../watch_list/controller/watchlist_controller.dart';


class UpcomingWatchCard extends StatelessWidget {
  final WatchlistEpisode episode;

  const UpcomingWatchCard({
    super.key,
    required this.episode,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.find<WatchlistController>();

    final posterUrl = episode.posterPath != null &&
        episode.posterPath!.isNotEmpty
        ? 'https://image.tmdb.org/t/p/w200${episode.posterPath}'
        : null;

    final airDate = episode.airDate;

    return Column(
      children: [
        GestureDetector(
          onTap: () {
            HapticFeedback.lightImpact();
            controller.openEpisodeDetails(episode);
          },
          child: Container(
            height: 100,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.grey.shade900,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.10),
                  blurRadius: 10,
                  spreadRadius: 0,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                // Poster
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: posterUrl != null
                      ? Image.network(
                    posterUrl,
                    width: 60,
                    height: 72,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        width: 60,
                        height: 72,
                        child: Icon(Icons.tv),
                      );
                    },
                  )
                      : const SizedBox(
                    width: 60,
                    height: 72,
                    child: Icon(Icons.tv),
                  ),
                ),

                const SizedBox(width: 12),

                // Show and episode information
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Show title - opens Show Details
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          controller.openShowDetails(episode.showId);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 1.5,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: theme.cardTheme.color,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: Colors.white,
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 4,
                              right: 2,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Text(
                                    episode.showTitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.chevron_right,
                                  size: 15,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),

                      // Season and episode number
                      Text(
                        'S${episode.seasonNumber} | E${episode.episodeNumber}',
                        style: theme.textTheme.bodyMedium,
                      ),

                      // Episode title
                      Flexible(
                        child: Text(
                          episode.episodeTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // Air date
                SizedBox(
                  width: 65,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        airDate != null
                            ? '${airDate.day} ${_monthName(airDate.month)}'
                            : 'TBA',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (airDate != null)
                        Text(
                          _weekdayName(airDate.weekday),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 5),
      ],
    );
  }

  String _monthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];

    return months[month - 1];
  }

  String _weekdayName(int weekday) {
    const weekdays = [
      'Mon', 'Tue', 'Wed', 'Thu',
      'Fri', 'Sat', 'Sun',
    ];

    return weekdays[weekday - 1];
  }
}
