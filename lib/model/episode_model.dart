class EpisodeModel {
  final String id;
  final String title;
  final String description;
  final String dateTime;
  final String duration;
  final String audioUrl;
  final String audioDesc;

  EpisodeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.duration,
    required this.audioUrl,
    required this.audioDesc,
  });

  factory EpisodeModel.fromJson(Map<String, dynamic> json) {
    return EpisodeModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      dateTime: json['dateTime'],
      duration: json['duration'],
      audioUrl: json['audioUrl'],
      audioDesc: json['audioDesc'],
    );
  }
}
