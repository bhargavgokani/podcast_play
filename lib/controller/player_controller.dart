import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:podcast_play/model/episode_model.dart';
import 'package:podcast_play/model/podcast_model.dart';

class PlayerController extends GetxController {
  final AudioPlayer _audioPlayer = AudioPlayer();
  final Rx<PodcastModel?> currentPodcast = Rx<PodcastModel?>(null);
  final Rx<EpisodeModel?> currentEpisode = Rx<EpisodeModel?>(null);
  final RxBool isPlaying = false.obs;
  final Rx<Duration> totalDuration = Duration.zero.obs;
  final Rx<Duration> currentPosition = Duration.zero.obs;
  final RxDouble playbackSpeed = 1.0.obs;

  @override
  void onInit() {
    super.onInit();

    _audioPlayer.durationStream.listen((duration) {
      if (duration != null) {
        totalDuration.value = duration;
      }
    });

    _audioPlayer.positionStream.listen((position) {
      currentPosition.value = position;
    });

    _audioPlayer.playerStateStream.listen((state) {
      isPlaying.value = state.playing;
    });
  }

  Future<void> playEpisode({
    required PodcastModel podcast,
    required EpisodeModel episode,
  }) async {
    try {
      if (currentEpisode.value?.id == episode.id) {
        resume();
        return;
      }

      currentPodcast.value = podcast;
      currentEpisode.value = episode;

      await _audioPlayer.setUrl(episode.audioUrl);
      await _audioPlayer.setSpeed(playbackSpeed.value);
      await _audioPlayer.play();
    } catch (e) {
      print('Error playing episode: $e');
    }
  }

  void pause() {
    _audioPlayer.pause();
  }

  void resume() {
    _audioPlayer.play();
  }

  void togglePlayPause() {
    if (isPlaying.value) {
      pause();
    } else {
      resume();
    }
  }

  void seekTo(Duration position) {
    _audioPlayer.seek(position);
  }

  Future<void> setSpeed(double speed) async {
    playbackSpeed.value = speed;
    await _audioPlayer.setSpeed(speed);
  }

  void rewind10() {
    final newPosition =
        currentPosition.value - const Duration(seconds: 10);
    seekTo(newPosition > Duration.zero ? newPosition : Duration.zero);
  }

  void forward10() {
    final newPosition =
        currentPosition.value + const Duration(seconds: 10);

    if (newPosition < totalDuration.value) {
      seekTo(newPosition);
    }
  }

  void stop() {
    _audioPlayer.stop();
    currentEpisode.value = null;
    currentPodcast.value = null;
    currentPosition.value = Duration.zero;
    totalDuration.value = Duration.zero;
    isPlaying.value = false;
  }

  @override
  void onClose() {
    _audioPlayer.dispose();
    super.onClose();
  }
}
