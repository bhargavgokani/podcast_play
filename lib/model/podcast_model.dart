import 'episode_model.dart';

class PodcastModel {
  final String id;
  final String title;
  final String author;
  final String thumbnail;
  final String description;
  final List<EpisodeModel> episodes;

  PodcastModel({
    required this.id,
    required this.title,
    required this.author,
    required this.thumbnail,
    required this.description,
    required this.episodes,
  });

  factory PodcastModel.fromJson(Map<String, dynamic> json) {
    return PodcastModel(
      id: json['id'],
      title: json['title'],
      author: json['author'],
      thumbnail: json['thumbnail'],
      description: json['description'],
      episodes: (json['episodes'] as List)
          .map((e) => EpisodeModel.fromJson(e))
          .toList(),
    );
  }
}
