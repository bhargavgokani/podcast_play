import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:podcast_play/commons/base_assets.dart';
import 'package:podcast_play/commons/base_string.dart';
import 'package:podcast_play/controller/player_controller.dart';

class PlayerScreen extends GetView<PlayerController> {
  const PlayerScreen({super.key});

  //region build
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: _body(),
      // bottomNavigationBar: _miniInfoBar(),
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
      title: Obx(() {
        return Text(controller.currentEpisode.value?.title ?? "");
      }),
      centerTitle: true,
      elevation: 0,
    );
  }
  //endregion

  //region body
  Widget _body() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 12),
          _coverImage(),
          const SizedBox(height: 20),
          _titleSection(),
          const SizedBox(height: 4),
          _description(),
          const SizedBox(height: 16),
          _progressSection(),
          // const SizedBox(height: 4),
          _controls(),
        ],
      ),
    );
  }

  //endregion

  //region cover image
  Widget _coverImage() {
    return Obx(() {
      return ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Image.asset(
          controller.currentPodcast.value?.thumbnail ?? BaseAssets.thumbnailImg,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      );
    });
  }

  //endregion

  //region title
  Widget _titleSection() {
    return Obx(() {
      final podcast = controller.currentPodcast.value;
      return Column(
        children: [
          Text(
            podcast?.title ?? "",
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            podcast?.author ?? "",
            style: const TextStyle(
              fontSize: 13,
              color: Colors.white70,
            ),
          ),
        ],
      );
    });
  }

  //endregion

  //region description
  Widget _description() {
    return Obx(() {
      return Text(
        controller.currentEpisode.value?.description ?? "",
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 13,
          color: Colors.white70,
          height: 1.4,
        ),
      );
    });
  }

  //endregion

  //region progress
  Widget _progressSection() {
    return Obx(() {
      final position = controller.currentPosition.value;
      final duration = controller.totalDuration.value;

      return Column(
        children: [
          Slider(
            value: position.inSeconds.toDouble().clamp(
                  0,
                  duration.inSeconds.toDouble(),
                ),
            max: duration.inSeconds.toDouble().clamp(1, double.infinity),
            onChanged: (value) {
              controller.seekTo(Duration(seconds: value.toInt()));
            },
            activeColor: const Color(0xFF6C5CE7),
            inactiveColor: Colors.white24,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDuration(position),
                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                ),
                Text(
                  _formatDuration(duration),
                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  //endregion
  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  //region controls
  Widget _controls() {
    return Column(
      children: [
        Obx(() {
          return DropdownButtonHideUnderline(
            child: DropdownButton<double>(
              value: controller.playbackSpeed.value,
              dropdownColor: const Color(0xFF1E1F3F),
              items: const [
                DropdownMenuItem(value: 1.0, child: Text('1x')),
                DropdownMenuItem(value: 1.25, child: Text('1.25x')),
                DropdownMenuItem(value: 1.5, child: Text('1.5x')),
              ],
              onChanged: (value) {
                if (value != null) {
                  controller.setSpeed(value);
                }
              },
            ),
          );
        }),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _controlIcon(Icons.replay_10, controller.rewind10),
            _playButton(),
            _controlIcon(Icons.forward_10, controller.forward10),
          ],
        ),
      ],
    );
  }

  //endregion

//region control icon
  Widget _controlIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        width: 48,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white12,
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 22,
        ),
      ),
    );
  }

//endregion

  //region play button
  Widget _playButton() {
    return Obx(() {
      return GestureDetector(
        onTap: controller.togglePlayPause,
        child: Container(
          height: 70,
          width: 70,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFF6C5CE7),
          ),
          child: Icon(
            controller.isPlaying.value ? Icons.pause : Icons.play_arrow,
            size: 36,
            color: Colors.white,
          ),
        ),
      );
    });
  }

  //endregion

  //region bottom mini info
  Widget _miniInfoBar() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Color(0xFF1E1F3F),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              BaseAssets.thumbnailImg,
              height: 40,
              width: 40,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              "BaseString.podcastTitle",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Icon(Icons.play_arrow, color: Colors.white),
        ],
      ),
    );
  }

  //endregion

  //region helpers
  Widget _iconCircle(IconData icon) {
    return Container(
      height: 36,
      width: 36,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white12,
      ),
      child: Icon(icon, size: 18),
    );
  }
//endregion
}
