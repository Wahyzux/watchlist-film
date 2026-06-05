import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'movie_provider.dart';

class LanguageProvider extends ChangeNotifier {
  String _currentLanguageCode = 'en-US';

  String get currentLanguageCode => _currentLanguageCode;

  void setLanguage(BuildContext context, String code) {
    if (_currentLanguageCode != code) {
      _currentLanguageCode = code;
      notifyListeners();

      final movieProvider = Provider.of<MovieProvider>(context, listen: false);
      movieProvider.fetchOnlineTrending(code);
    }
  }

  String getText(String key) {
    return _translations[_currentLanguageCode]?[key] ?? key;
  }

  final Map<String, Map<String, String>> _translations = {
    'en-US': {
      'welcome_back': 'Welcome back, ',
      'ready_journey': 'Ready for your next cinematic journey?',
      'search_hint': 'Search any movie from MovW...',
      'search_watchlist_hint': 'Search your watchlist...',
      'trending_now': 'Trending Now',
      'popular': 'Popular',
      'top_rated': 'Top Rated (Recommended)',
      'refresh': 'Refresh',
      'watch_trailer': 'Watch Trailer',
      'search_results': 'Search Results',
      'no_movies_found': 'No movies found for',
      'my_watchlist': 'My Watchlist',
      'unwatched': 'Unwatched',
      'watching': 'Watching',
      'watched': 'Watched',
      'plan_to_watch': 'Plan to Watch',
      'account_settings': 'Account Settings',
      'notification_pref': 'Notification Preferences',
      'privacy_policy': 'Privacy Policy',
      'help_center': 'Help Center',
      'send_feedback': 'Send Feedback',
      'feedback_title': 'Send Feedback',
      'feedback_name_hint': 'Your Name',
      'feedback_hint': 'Tell us what you think or report a bug...',
      'feedback_submit': 'Submit',
      'feedback_success': 'Feedback sent successfully!',
      'feedback_failed': 'Failed to send feedback. Please try again.',
      'sending': 'Sending...',
      'log_out': 'Log Out',
      'select_language': 'Select Language',
      'nav_home': 'Home',
      'nav_watchlist': 'Watchlist',
      'nav_profile': 'Profile',
      'close': 'Close',
      'language': 'Language',
    },
    'id-ID': {
      'welcome_back': 'Selamat datang, ',
      'ready_journey': 'Siap untuk petualangan sinematikmu?',
      'search_hint': 'Cari film dari MovW...',
      'search_watchlist_hint': 'Cari di daftar tonton...',
      'trending_now': 'Sedang Tren',
      'popular': 'Populer',
      'top_rated': 'Rating Tertinggi (Rekomendasi)',
      'refresh': 'Muat Ulang',
      'watch_trailer': 'Tonton Trailer',
      'search_results': 'Hasil Pencarian',
      'no_movies_found': 'Tidak ada film ditemukan untuk',
      'my_watchlist': 'Daftar Tonton Saya',
      'unwatched': 'Belum Ditonton',
      'watching': 'Sedang Ditonton',
      'watched': 'Selesai Ditonton',
      'plan_to_watch': 'Akan Ditonton',
      'account_settings': 'Pengaturan Akun',
      'notification_pref': 'Preferensi Notifikasi',
      'privacy_policy': 'Kebijakan Privasi',
      'help_center': 'Pusat Bantuan',
      'send_feedback': 'Kirim Masukan',
      'feedback_title': 'Kirim Masukan',
      'feedback_name_hint': 'Nama Anda',
      'feedback_hint': 'Beritahu kami pendapat Anda atau laporkan bug...',
      'feedback_submit': 'Kirim',
      'feedback_success': 'Masukan berhasil dikirim!',
      'feedback_failed': 'Gagal mengirim masukan. Silakan coba lagi.',
      'sending': 'Mengirim...',
      'log_out': 'Keluar',
      'select_language': 'Pilih Bahasa',
      'nav_home': 'Beranda',
      'nav_watchlist': 'Daftar Tonton',
      'nav_profile': 'Profil',
      'close': 'Tutup',
      'language': 'Bahasa',
    },
    'ja-JP': {
      'welcome_back': 'おかえりなさい、',
      'ready_journey': '次の映画の旅への準備はできましたか？',
      'search_hint': 'MovWから映画を検索...',
      'search_watchlist_hint': 'マイリストを検索...',
      'trending_now': 'トレンド',
      'popular': '人気',
      'top_rated': '高評価（おすすめ）',
      'refresh': '更新',
      'watch_trailer': '予告編を見る',
      'search_results': '検索結果',
      'no_movies_found': '映画が見つかりません:',
      'my_watchlist': 'マイリスト',
      'unwatched': '未視聴',
      'watching': '視聴中',
      'watched': '視聴済み',
      'plan_to_watch': '視聴予定',
      'account_settings': 'アカウント設定',
      'notification_pref': '通知設定',
      'privacy_policy': 'プライバシーポリシー',
      'help_center': 'ヘルプセンター',
      'send_feedback': 'フィードバックを送信',
      'feedback_title': 'フィードバックを送信',
      'feedback_name_hint': 'お名前',
      'feedback_hint': 'ご意見やバグの報告をお聞かせください...',
      'feedback_submit': '送信',
      'feedback_success': 'フィードバックが送信されました！',
      'feedback_failed': '送信に失敗しました。もう一度お試しください。',
      'sending': '送信中...',
      'log_out': 'ログアウト',
      'select_language': '言語を選択',
      'nav_home': 'ホーム',
      'nav_watchlist': 'マイリスト',
      'nav_profile': 'プロフィール',
      'close': '閉じる',
      'language': '言語設定',
    },
  };
}
