enum WatchStatus { belumDitonton, sedangDitonton, selesaiDitonton }

class Movie {
  final String id;
  final String title;
  final List<String> genres;
  final int year;
  final double rating;
  final int duration;
  final String posterUrl;
  WatchStatus status;
  double progress;
  final String description;
  final String director;

  Movie({
    required this.id,
    required this.title,
    required this.genres,
    required this.year,
    required this.rating,
    required this.duration,
    required this.posterUrl,
    this.status = WatchStatus.belumDitonton,
    this.progress = 0.0,
    this.description = '',
    this.director = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'genres': genres,
      'year': year,
      'rating': rating,
      'duration': duration,
      'posterUrl': posterUrl,
      'status': status.index,
      'progress': progress,
      'description': description,
      'director': director,
    };
  }

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'],
      genres: List<String>.from(json['genres']),
      year: json['year'],
      rating: (json['rating'] as num).toDouble(),
      duration: json['duration'],
      posterUrl: json['posterUrl'],
      status: WatchStatus.values[json['status'] ?? 0],
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
      director: json['director'] ?? '',
    );
  }

  Movie copyWith({
    String? id,
    String? title,
    List<String>? genres,
    int? year,
    double? rating,
    int? duration,
    String? posterUrl,
    WatchStatus? status,
    double? progress,
    String? description,
    String? director,
  }) {
    return Movie(
      id: id ?? this.id,
      title: title ?? this.title,
      genres: genres ?? this.genres,
      year: year ?? this.year,
      rating: rating ?? this.rating,
      duration: duration ?? this.duration,
      posterUrl: posterUrl ?? this.posterUrl,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      description: description ?? this.description,
      director: director ?? this.director,
    );
  }
}
