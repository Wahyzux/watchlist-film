import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../providers/movie_provider.dart';
import '../providers/language_provider.dart';
import '../widgets/movie_card.dart';
import '../widgets/movw_logo.dart';
import '../models/movie.dart';
import '../theme/app_theme.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final movieProvider = Provider.of<MovieProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final filteredList = movieProvider.filteredWatchlist;
    final totalCount = movieProvider.watchlist.length;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const MovWLogoText(fontSize: 26),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 18.0,
              vertical: 12.0,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF16171B),
                borderRadius: BorderRadius.circular(30.0),
                border: Border.all(color: const Color(0xFF24262E), width: 1.0),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  movieProvider.setSearchQuery(value);
                },
                style: GoogleFonts.inter(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  hintText: languageProvider.getText('search_watchlist_hint'),
                  hintStyle: GoogleFonts.inter(
                    color: AppTheme.textMuted.withOpacity(0.5),
                    fontSize: 14,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppTheme.textMuted,
                    size: 20,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.clear_rounded,
                            color: AppTheme.textMuted,
                            size: 18,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            movieProvider.setSearchQuery('');
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 16,
                  ),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 18.0,
              vertical: 12.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  languageProvider.getText('my_watchlist'),
                  style: GoogleFonts.outfit(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E2024),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF2D3039),
                      width: 1.0,
                    ),
                  ),
                  child: Text(
                    '$totalCount Movies',
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.peachText,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: filteredList.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    itemCount: filteredList.length,
                    itemBuilder: (context, index) {
                      return MovieCard(movie: filteredList[index]);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddMovieSheet(context),
        backgroundColor: AppTheme.accentRed,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        elevation: 6,
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.movie_filter_outlined,
            color: AppTheme.textMuted,
            size: 64,
          ),
          const SizedBox(height: 16),
          Text(
            _searchController.text.isNotEmpty
                ? 'Film tidak ditemukan'
                : 'Stack Anda kosong',
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _searchController.text.isNotEmpty
                ? 'Cobalah mencari dengan kata kunci lain.'
                : 'Mulai buat watchlist bioskop Anda dengan mengetuk tombol "+".',
            style: GoogleFonts.inter(color: AppTheme.textMuted, fontSize: 13),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showAddMovieSheet(BuildContext context) {
    final movieProvider = Provider.of<MovieProvider>(context, listen: false);
    final formKey = GlobalKey<FormState>();

    final posterUrlController = TextEditingController();
    final titleController = TextEditingController();
    final directorController = TextEditingController();
    final descriptionController = TextEditingController();

    int selectedYear = DateTime.now().year;
    String selectedGenre = 'Action';
    double selectedRating = 3.5;

    WatchStatus selectedStatus = WatchStatus.belumDitonton;
    double selectedProgress = 0.5;

    final List<String> genreOptions = [
      'Action',
      'Comedy',
      'Drama',
      'Horror',
      'Sci-Fi',
      'Romance',
      'Thriller',
      'Animation',
      'Documentary',
      'Fantasy',
      'Mystery',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.cardBg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 24.0,
                right: 24.0,
                top: 20.0,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20.0,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Tambah Film',
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 24),

                      Text(
                        'URL Poster (opsional)',
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.peachText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: posterUrlController,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                        decoration: _buildInputDecoration(
                          'https://image.tmdb.org/t/p/w500/...',
                          Icons.image_outlined,
                        ),
                      ),
                      const SizedBox(height: 16),

                      Text(
                        'Judul Film',
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.peachText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: titleController,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                        decoration: _buildInputDecoration(
                          'Masukkan judul film',
                          Icons.movie_outlined,
                        ),
                        validator: (value) => value == null || value.isEmpty
                            ? 'Judul tidak boleh kosong'
                            : null,
                      ),
                      const SizedBox(height: 16),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Sutradara',
                                  style: GoogleFonts.outfit(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.peachText,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: directorController,
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                  decoration: _buildInputDecoration(
                                    'Nama Sutradara',
                                    Icons.person_outline,
                                  ),
                                  validator: (value) =>
                                      value == null || value.isEmpty
                                      ? 'Sutradara wajib diisi'
                                      : null,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tahun',
                                  style: GoogleFonts.outfit(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.peachText,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          backgroundColor: AppTheme.cardBg,
                                          title: Text(
                                            'Pilih Tahun',
                                            style: GoogleFonts.outfit(
                                              color: Colors.white,
                                            ),
                                          ),
                                          content: SizedBox(
                                            width: 300,
                                            height: 300,
                                            child: YearPicker(
                                              firstDate: DateTime(1900),
                                              lastDate: DateTime.now().add(
                                                const Duration(days: 365 * 5),
                                              ),
                                              initialDate: DateTime(
                                                selectedYear,
                                              ),
                                              selectedDate: DateTime(
                                                selectedYear,
                                              ),
                                              onChanged: (DateTime dateTime) {
                                                setModalState(() {
                                                  selectedYear = dateTime.year;
                                                });
                                                Navigator.pop(context);
                                              },
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    height: 52,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1B1C20),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: const Color(0xFF2A2C35),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.calendar_month_outlined,
                                          color: AppTheme.textMuted,
                                          size: 18,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          selectedYear.toString(),
                                          style: GoogleFonts.inter(
                                            color: Colors.white,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      Text(
                        'Genre',
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.peachText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: selectedGenre,
                        dropdownColor: const Color(0xFF1B1C20),
                        icon: const Icon(
                          Icons.arrow_drop_down,
                          color: AppTheme.textMuted,
                        ),
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                        decoration:
                            _buildInputDecoration(
                              '',
                              Icons.category_outlined,
                            ).copyWith(
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 16,
                              ),
                            ),
                        items: genreOptions.map((String genre) {
                          return DropdownMenuItem<String>(
                            value: genre,
                            child: Text(genre),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            setModalState(() {
                              selectedGenre = newValue;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 16),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1B1C20),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFF2A2C35)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Rating',
                              style: GoogleFonts.outfit(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 12),
                            RatingBar.builder(
                              initialRating: selectedRating,
                              minRating: 0.5,
                              direction: Axis.horizontal,
                              allowHalfRating: true,
                              itemCount: 5,
                              itemPadding: const EdgeInsets.symmetric(
                                horizontal: 4.0,
                              ),
                              unratedColor: const Color(0xFF2A2C35),
                              itemBuilder: (context, _) => const Icon(
                                Icons.star_rounded,
                                color: AppTheme.ratingGold,
                              ),
                              onRatingUpdate: (rating) {
                                selectedRating = rating;
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      const SizedBox(height: 16),

                      Text(
                        'Status Tontonan',
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.peachText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _buildStatusChoice(
                            setModalState,
                            WatchStatus.belumDitonton,
                            'Belum',
                            selectedStatus,
                            () {
                              selectedStatus = WatchStatus.belumDitonton;
                            },
                          ),
                          const SizedBox(width: 10),
                          _buildStatusChoice(
                            setModalState,
                            WatchStatus.sedangDitonton,
                            'Sedang',
                            selectedStatus,
                            () {
                              selectedStatus = WatchStatus.sedangDitonton;
                            },
                          ),
                          const SizedBox(width: 10),
                          _buildStatusChoice(
                            setModalState,
                            WatchStatus.selesaiDitonton,
                            'Selesai',
                            selectedStatus,
                            () {
                              selectedStatus = WatchStatus.selesaiDitonton;
                            },
                          ),
                        ],
                      ),

                      if (selectedStatus == WatchStatus.sedangDitonton) ...[
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Progress:',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: AppTheme.textMuted,
                              ),
                            ),
                            Text(
                              '${(selectedProgress * 100).toInt()}%',
                              style: GoogleFonts.outfit(
                                color: AppTheme.peachText,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Slider(
                          value: selectedProgress,
                          activeColor: AppTheme.accentRed,
                          inactiveColor: const Color(0xFF2C2D35),
                          onChanged: (val) {
                            setModalState(() {
                              selectedProgress = val;
                            });
                          },
                        ),
                      ],
                      const SizedBox(height: 16),

                      Text(
                        'Catatan',
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.peachText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: descriptionController,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                        maxLines: 3,
                        decoration: _buildInputDecoration(
                          'Tambahkan catatan atau opini Anda...',
                          Icons.notes_outlined,
                        ),
                      ),
                      const SizedBox(height: 24),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              final movie = Movie(
                                id: Random().nextInt(100000).toString(),
                                title: titleController.text,
                                genres: [selectedGenre],
                                year: selectedYear,
                                rating: selectedRating * 2,
                                duration: 120,
                                posterUrl: posterUrlController.text.isNotEmpty
                                    ? posterUrlController.text
                                    : 'https://images.unsplash.com/photo-1594909122845-11baa439b7bf?q=80&w=400',
                                status: selectedStatus,
                                progress:
                                    selectedStatus == WatchStatus.sedangDitonton
                                    ? selectedProgress
                                    : 0.0,
                                description:
                                    descriptionController.text.isNotEmpty
                                    ? descriptionController.text
                                    : 'Ditambahkan secara manual.',
                                director: directorController.text,
                              );

                              movieProvider.addMovie(movie);
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.accentRed,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Simpan Film',
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildStatusChoice(
    StateSetter setModalState,
    WatchStatus status,
    String label,
    WatchStatus currentStatus,
    VoidCallback onTap,
  ) {
    final isSelected = currentStatus == status;
    return Expanded(
      child: InkWell(
        onTap: () {
          setModalState(onTap);
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.accentRed.withValues(alpha: 0.15)
                : const Color(0xFF1B1C20),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? AppTheme.accentRed : const Color(0xFF2A2C35),
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? AppTheme.accentRed : AppTheme.textMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hint, IconData icon) {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFF1B1C20),
      prefixIcon: Icon(icon, color: AppTheme.textMuted, size: 18),
      hintText: hint,
      hintStyle: GoogleFonts.inter(
        color: AppTheme.textMuted.withOpacity(0.5),
        fontSize: 13,
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF2A2C35)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF2A2C35)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppTheme.peachText, width: 1),
      ),
    );
  }
}
