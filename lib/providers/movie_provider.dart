import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie.dart';
import '../services/tmdb_service.dart';

class MovieProvider with ChangeNotifier {
  final _tmdbService = TMDBService();
  List<Movie> _watchlist = [];
  List<Movie> _onlineTrendingMovies = [];
  List<Movie> _popularMovies = [];
  List<Movie> _topRatedMovies = [];
  bool _isLoadingTrending = false;
  String _searchQuery = '';
  bool _isLoggedIn = false;
  String _username = 'Alex';
  String _userEmail = 'alex.cinestack@example.com';

  List<Movie> get watchlist => _watchlist;
  List<Movie> get onlineTrendingMovies => _onlineTrendingMovies;
  List<Movie> get popularMovies => _popularMovies;
  List<Movie> get topRatedMovies => _topRatedMovies;
  bool get isLoadingTrending => _isLoadingTrending;
  String get searchQuery => _searchQuery;
  bool get isLoggedIn => _isLoggedIn;
  String get username => _username;
  String get userEmail => _userEmail;

  MovieProvider() {
    _loadFromPrefs();
    fetchOnlineTrending();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<Movie> get filteredWatchlist {
    if (_searchQuery.isEmpty) {
      return _watchlist;
    }
    return _watchlist
        .where(
          (movie) =>
              movie.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              movie.genres.any(
                (g) => g.toLowerCase().contains(_searchQuery.toLowerCase()),
              ),
        )
        .toList();
  }

  int get watchedCount =>
      _watchlist.where((m) => m.status == WatchStatus.selesaiDitonton).length;
  int get watchingCount =>
      _watchlist.where((m) => m.status == WatchStatus.sedangDitonton).length;
  int get planToWatchCount =>
      _watchlist.where((m) => m.status == WatchStatus.belumDitonton).length;

  StreamSubscription<QuerySnapshot>? _watchlistSubscription;

  Future<void> addMovie(Movie movie) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('watchlist')
          .doc(movie.id)
          .set(movie.toJson());
    } else {
      _watchlist.insert(0, movie);
      notifyListeners();
    }
  }

  Future<void> updateMovieStatus(
    String id,
    WatchStatus status, {
    double progress = 0.0,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('watchlist')
          .doc(id)
          .update({
            'status': status.index,
            'progress': status == WatchStatus.sedangDitonton ? progress : 0.0,
          });
    }
  }

  Future<void> deleteMovie(String id) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('watchlist')
          .doc(id)
          .delete();
    }
  }

  String _photoUrl = '';
  String get photoUrl => _photoUrl;

  void _loadFromPrefs() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user != null) {
        _isLoggedIn = true;
        _userEmail = user.email ?? '';
        _username = user.displayName ?? _userEmail.split('@')[0];
        _photoUrl = user.photoURL ?? '';

        _watchlistSubscription?.cancel();
        _watchlistSubscription = FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('watchlist')
            .snapshots()
            .listen((snapshot) {
              _watchlist = snapshot.docs
                  .map((doc) => Movie.fromJson(doc.data()))
                  .toList();
              notifyListeners();
            });
      } else {
        _isLoggedIn = false;
        _userEmail = '';
        _username = '';
        _photoUrl = '';
        _watchlist = [];
        _watchlistSubscription?.cancel();
        notifyListeners();
      }
    });
  }

  Future<bool> login(String email, String password) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return true;
    } catch (e) {
      print('Firebase Login Error: $e');
      return false;
    }
  }

  Future<bool> register(String email, String password, String username) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      final user = userCredential.user;
      if (user != null) {
        await user.updateDisplayName(username);

        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'email': email,
          'username': username,
          'createdAt': FieldValue.serverTimestamp(),
          'photoUrl': '',
        });

        _username = username;
        notifyListeners();
      }
      return true;
    } catch (e) {
      print('Firebase Register Error: $e');
      return false;
    }
  }

  Future<void> updateProfilePhoto(String newPhotoUrl) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await user.updatePhotoURL(newPhotoUrl);
        _photoUrl = newPhotoUrl;
        notifyListeners();
      }
    } catch (e) {
      print('Firebase Update Photo Error: $e');
    }
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
  }

  List<Movie> _mapToMovies(List<Map<String, dynamic>> results) {
    return results.map((m) {
      return Movie(
        id: m['id'].toString(),
        title: m['title'],
        genres: List<String>.from(m['genres'] ?? ['Drama']),
        year: DateTime.tryParse(m['release_date'] ?? '')?.year ?? 2026,
        rating: m['vote_average'],
        duration: m['runtime'] ?? 120,
        posterUrl: m['poster_url'],
        status: WatchStatus.belumDitonton,
        description: m['overview'] ?? '',
      );
    }).toList();
  }

  Future<void> fetchOnlineTrending([String language = 'en-US']) async {
    _isLoadingTrending = true;
    notifyListeners();

    try {
      final trendingResults = await _tmdbService.getTrendingMovies(
        language: language,
      );
      final popularResults = await _tmdbService.getPopularMovies(
        language: language,
      );
      final topRatedResults = await _tmdbService.getTopRatedMovies(
        language: language,
      );

      _onlineTrendingMovies = _mapToMovies(trendingResults);
      _popularMovies = _mapToMovies(popularResults);
      _topRatedMovies = _mapToMovies(topRatedResults);
    } catch (e) {
      print('Provider load movies error: $e');
    } finally {
      _isLoadingTrending = false;
      notifyListeners();
    }
  }

  Future<List<Movie>> searchFromTMDB(
    String query, [
    String language = 'en-US',
  ]) async {
    if (query.trim().isEmpty) return [];

    try {
      final results = await _tmdbService.searchMovies(
        query,
        language: language,
      );

      List<Movie> mappedList = [];
      for (var m in results) {
        mappedList.add(
          Movie(
            id: m['id'].toString(),
            title: m['title'],
            genres: List<String>.from(m['genres'] ?? ['Drama']),
            year: DateTime.tryParse(m['release_date'] ?? '')?.year ?? 2026,
            rating: m['vote_average'],
            duration: m['runtime'] ?? 120,
            posterUrl: m['poster_url'],
            status: WatchStatus.belumDitonton,
            description: m['overview'] ?? '',
          ),
        );
      }
      return mappedList;
    } catch (e) {
      print('Provider search online error: $e');
      return [];
    }
  }

  Future<int> getMovieRuntime(String id, [String language = 'en-US']) async {
    final intId = int.tryParse(id);
    if (intId != null) {
      return await _tmdbService.getMovieRuntime(intId, language: language);
    }
    return 120;
  }
}
