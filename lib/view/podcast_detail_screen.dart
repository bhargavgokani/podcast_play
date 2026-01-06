import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:podcast_play/commons/base_assets.dart';
import 'package:podcast_play/commons/base_string.dart';
import 'package:podcast_play/controller/player_controller.dart';
import 'package:podcast_play/binding/routes.dart';

import '../model/podcast_model.dart';

class PodcastDetailScreen extends GetView<PlayerController> {
  PodcastDetailScreen({super.key});

  late final PodcastModel podcast = Get.arguments as PodcastModel;

  //region build
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: _body(),
    );
  }

  //endregion

  //region appbar
  PreferredSizeWidget _appBar() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios),
        onPressed: () => Get.back(),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
    );
  }

  //endregion

  //region body
  Widget _body() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _podcastHeader(),
          const SizedBox(height: 16),
          _description(),
          const SizedBox(height: 24),
          _episodeTitle(),
          const SizedBox(height: 12),
          _episodeList(),
        ],
      ),
    );
  }

  //endregion

  //region podcast header
  Widget _podcastHeader() {
    return Center(
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              podcast.thumbnail,
              height: 180,
              width: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            podcast.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            podcast.author,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  //endregion

  //region description
  Widget _description() {
    return Text(
      podcast.description,
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontSize: 13,
        color: Colors.white70,
        height: 1.4,
      ),
    );
  }

  //endregion

  //region section title
  Widget _episodeTitle() {
    return const Text(
      BaseString.availableEp,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  //endregion

  //region episode list
  Widget _episodeList() {
    return ListView.separated(
      itemCount: podcast.episodes.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final episode = podcast.episodes[index];

        return Obx(() {
          final isCurrentEpisode =
              controller.currentEpisode.value?.id == episode.id &&
                  controller.currentPodcast.value?.id == podcast.id;

          return _episodeTile(
            title: episode.title,
            duration: episode.duration,
            description: episode.audioDesc,
            isPlaying: isCurrentEpisode,
            onTap: () {
              controller.playEpisode(
                podcast: podcast,
                episode: episode,
              );
              Get.toNamed(Routes.playerScreen);
            },
          );
        });
      },
    );
  }

  //endregion

  //region episode tile
  Widget _episodeTile({
    required String title,
    required String duration,
    required String description,
    required bool isPlaying,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isPlaying
              ? const Color(0xFF2A2D6B) // highlighted
              : const Color(0xFF1E1F3F),
          border: isPlaying
              ? Border.all(color: const Color(0xFF6C5CE7), width: 1)
              : null,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isPlaying
                                ? const Color(0xFF6C5CE7)
                                : Colors.white,
                          ),
                        ),
                      ),
                      if (isPlaying)
                        const Padding(
                          padding: EdgeInsets.only(left: 6),
                          child: Text(
                            'Now Playing',
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFF6C5CE7),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    duration,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white54,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isPlaying
                    ? const Color(0xFF6C5CE7)
                    : Colors.white12,
              ),
              child: Icon(
                isPlaying ? Icons.equalizer : Icons.play_arrow,
                color: Colors.white,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }

//endregion
}
