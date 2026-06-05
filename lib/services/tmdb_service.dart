import 'dart:convert';
import 'package:http/http.dart' as http;

class TMDBService {
  static const String _apiKey = '73785bb1feee97f9e5f2dcda0960eb7f';
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  static const String _imagePrefix = 'https://image.tmdb.org/t/p/w500';

  static final Map<int, String> _genresMap = {
    28: 'Action',
    12: 'Adventure',
    16: 'Animation',
    35: 'Comedy',
    80: 'Crime',
    99: 'Documentary',
    18: 'Drama',
    10751: 'Family',
    14: 'Fantasy',
    36: 'History',
    27: 'Horror',
    10402: 'Music',
    9648: 'Mystery',
    10749: 'Romance',
    878: 'Sci-Fi',
    10770: 'TV Movie',
    53: 'Thriller',
    10752: 'War',
    37: 'Western',
  };

  static final List<Map<String, dynamic>> _offlineFallbackMovies = [
    {
      'id': 42009,
      'title': 'Black Mirror',
      'release_date': '2011-12-04',
      'vote_average': 8.3,
      'runtime': 60,
      'genre_ids': [878, 18, 9648],
      'overview':
          'Antologi fiksi ilmiah yang mengeksplorasi sisi gelap teknologi modern dan bagaimana itu memengaruhi kemanusiaan.',
      'poster_path': '/7WBiGv5of19Hxi4H65r7vns824C.jpg',
      'custom_poster':
          'https://image.tmdb.org/t/p/w500/7WBiGv5of19Hxi4H65r7vns824C.jpg',
    },
    {
      'id': 1399,
      'title': 'Game of Thrones',
      'release_date': '2011-04-17',
      'vote_average': 8.4,
      'runtime': 60,
      'genre_ids': [18, 10765, 10759],
      'overview':
          'Sembilan keluarga bangsawan bertarung memperebutkan takhta besi di benua mistis Westeros.',
      'poster_path': '/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg',
      'custom_poster':
          'https://image.tmdb.org/t/p/w500/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg',
    },
    {
      'id': 1402,
      'title': 'The Walking Dead',
      'release_date': '2010-10-31',
      'vote_average': 8.1,
      'runtime': 45,
      'genre_ids': [10759, 18, 10765],
      'overview':
          'Sekelompok orang yang selamat berjuang untuk bertahan hidup setelah dunia dikuasai oleh zombie (walkers).',
      'poster_path': '/gJCyS65ieDT827F2NR9Nx9ZLuw5.jpg',
      'custom_poster':
          'https://image.tmdb.org/t/p/w500/gJCyS65ieDT827F2NR9Nx9ZLuw5.jpg',
    },
    {
      'id': 1396,
      'title': 'Breaking Bad',
      'release_date': '2008-01-20',
      'vote_average': 8.9,
      'runtime': 49,
      'genre_ids': [18, 80],
      'overview':
          'Seorang guru kimia SMA yang didiagnosis menderita kanker paru-paru beralih ke pembuatan metamfetamin bersama mantan muridnya.',
      'poster_path': '/ggm6z1Z2QYm2xUe533z95b6X.jpg',
      'custom_poster':
          'https://image.tmdb.org/t/p/w500/ggm6z1Z2QYm2xUe533z95b6X.jpg',
    },
    {
      'id': 200875,
      'title': 'It: Welcome to Derry',
      'release_date': '2025-10-01',
      'vote_average': 8.5,
      'runtime': 60,
      'genre_ids': [9648, 18, 10765],
      'overview':
          'Prekuel dari kisah IT karya Stephen King, mengeksplorasi asal-usul Derry dan teror Pennywise sang badut.',
      'poster_path': '/6KBpIWkCKfl5U0s1FyQpG53p7Fn.jpg',
      'custom_poster':
          'https://image.tmdb.org/t/p/w500/6KBpIWkCKfl5U0s1FyQpG53p7Fn.jpg',
    },
    {
      'id': 202555,
      'title': 'Daredevil: Born Again',
      'release_date': '2025-03-04',
      'vote_average': 8.8,
      'runtime': 45,
      'genre_ids': [10759, 18, 80],
      'overview':
          'Matt Murdock dan Wilson Fisk berhadapan kembali di jalanan New York dalam kelanjutan aksi sang iblis pelindung Hell\'s Kitchen.',
      'poster_path': '/xDUoAsU8lQHOOoRkFiBuarmACDN.jpg',
      'custom_poster':
          'https://image.tmdb.org/t/p/w500/xDUoAsU8lQHOOoRkFiBuarmACDN.jpg',
    },
  ];

  static List<String> _getGenresFromIds(List<dynamic>? ids) {
    if (ids == null) return ['Drama'];
    List<String> genres = [];
    for (var id in ids) {
      if (_genresMap.containsKey(id)) {
        genres.add(_genresMap[id]!);
      }
    }
    if (genres.isEmpty) genres.add('Drama');
    return genres;
  }

  List<Map<String, dynamic>> _getMappedOfflineMovies() {
    return _offlineFallbackMovies.map((m) {
      return {
        'id': m['id'],
        'title': m['title'],
        'release_date': m['release_date'],
        'vote_average': m['vote_average'],
        'runtime': m['runtime'],
        'genres': _getGenresFromIds(m['genre_ids']),
        'overview': m['overview'],
        'poster_url': m['custom_poster'],
      };
    }).toList();
  }

  List<Map<String, dynamic>> _parseMovieList(String responseBody) {
    final data = json.decode(responseBody);
    final List results = data['results'] ?? [];

    List<Map<String, dynamic>> movies = [];
    for (var item in results) {
      final posterPath = item['poster_path'];
      final posterUrl = posterPath != null
          ? '$_imagePrefix$posterPath'
          : 'https://images.unsplash.com/photo-1594909122845-11baa439b7bf?q=80&w=400';

      movies.add({
        'id': item['id'],
        'title': item['title'] ?? 'Untitled Movie',
        'release_date': item['release_date'] ?? '2026-01-01',
        'vote_average': (item['vote_average'] as num?)?.toDouble() ?? 7.0,
        'runtime': 120,
        'genres': _getGenresFromIds(item['genre_ids']),
        'overview': item['overview'] ?? 'No overview available.',
        'poster_url': posterUrl,
      });
    }
    return movies;
  }

  Future<List<Map<String, dynamic>>> getTrendingMovies({
    String language = 'en-US',
  }) async {
    if (_apiKey.isEmpty) {
      await Future.delayed(const Duration(milliseconds: 600));
      return _getMappedOfflineMovies();
    }

    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/trending/movie/day?api_key=$_apiKey&language=$language',
        ),
      );
      if (response.statusCode == 200) {
        return _parseMovieList(response.body);
      }
    } catch (e) {
      print('TMDB Trending Error: $e');
    }
    return _getMappedOfflineMovies();
  }

  Future<List<Map<String, dynamic>>> getPopularMovies({
    String language = 'en-US',
  }) async {
    if (_apiKey.isEmpty) return _getMappedOfflineMovies();
    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/movie/popular?api_key=$_apiKey&language=$language',
        ),
      );
      if (response.statusCode == 200) {
        return _parseMovieList(response.body);
      }
    } catch (e) {
      print('TMDB Popular Error: $e');
    }
    return _getMappedOfflineMovies();
  }

  Future<List<Map<String, dynamic>>> getTopRatedMovies({
    String language = 'en-US',
  }) async {
    if (_apiKey.isEmpty) return _getMappedOfflineMovies();
    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/movie/top_rated?api_key=$_apiKey&language=$language',
        ),
      );
      if (response.statusCode == 200) {
        return _parseMovieList(response.body);
      }
    } catch (e) {
      print('TMDB Top Rated Error: $e');
    }
    return _getMappedOfflineMovies();
  }

  Future<List<Map<String, dynamic>>> searchMovies(
    String query, {
    String language = 'en-US',
  }) async {
    if (query.trim().isEmpty) return [];

    if (_apiKey.isEmpty) {
      final queryLower = query.toLowerCase();
      final filtered = _offlineFallbackMovies.where((m) {
        final title = (m['title'] as String).toLowerCase();
        return title.contains(queryLower);
      }).toList();

      List<Map<String, dynamic>> results = [];
      for (var m in filtered) {
        results.add({
          'id': m['id'],
          'title': m['title'],
          'release_date': m['release_date'],
          'vote_average': m['vote_average'],
          'runtime': m['runtime'],
          'genres': _getGenresFromIds(m['genre_ids']),
          'overview': m['overview'],
          'poster_url': m['custom_poster'],
        });
      }
      return results;
    }

    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/search/movie?api_key=$_apiKey&query=${Uri.encodeComponent(query)}&language=$language',
        ),
      );

      if (response.statusCode == 200) {
        return _parseMovieList(response.body);
      }
    } catch (e) {
      print('TMDB Search Error: $e');
    }
    return [];
  }

  Future<int> getMovieRuntime(int movieId, {String language = 'en-US'}) async {
    if (_apiKey.isEmpty) {
      final local = _offlineFallbackMovies.firstWhere(
        (m) => m['id'] == movieId,
        orElse: () => {'runtime': 120},
      );
      return local['runtime'] ?? 120;
    }

    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/movie/$movieId?api_key=$_apiKey&language=$language',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['runtime'] ?? 120;
      }
    } catch (e) {
      print('TMDB Details Error: $e');
    }
    return 120;
  }
}
