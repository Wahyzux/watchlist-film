import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/movie.dart';
import '../providers/movie_provider.dart';
import '../theme/app_theme.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF16171B),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: const Color(0xFF24262E), width: 1.0),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 90,
              height: 120,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15.0),
                  bottomLeft: Radius.circular(15.0),
                ),
                child: Image.network(
                  AppTheme.getCORSFriendlyUrl(movie.posterUrl),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFF23252F),
                      child: const Center(
                        child: Icon(
                          Icons.movie_outlined,
                          color: AppTheme.peachText,
                          size: 32,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            movie.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        _buildMovieActionMenu(context),
                      ],
                    ),
                    const SizedBox(height: 4),

                    Text(
                      '${movie.genres.join(" • ")} • ${movie.year}',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: AppTheme.textMuted,
                      ),
                    ),
                    const SizedBox(height: 16),

                    _buildStatusWidget(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusWidget(BuildContext context) {
    switch (movie.status) {
      case WatchStatus.sedangDitonton:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppTheme.watchingDot,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'Sedang Ditonton',
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.watchingDot,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Stack(
                children: [
                  Container(
                    height: 5,
                    width: double.infinity,
                    color: const Color(0xFF2C2D35),
                  ),
                  FractionallySizedBox(
                    widthFactor: movie.progress,
                    child: Container(height: 5, color: AppTheme.accentRed),
                  ),
                ],
              ),
            ),
          ],
        );

      case WatchStatus.belumDitonton:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF24262E),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF2F323C), width: 0.8),
          ),
          child: Text(
            'Belum Ditonton',
            style: GoogleFonts.outfit(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: const Color(0xFFD1D5DB),
            ),
          ),
        );

      case WatchStatus.selesaiDitonton:
        return Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF1E2620),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0x3381C784), width: 1.0),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle_outline_rounded,
                    color: Color(0xFF81C784),
                    size: 14,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Selesai Ditonton',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF81C784),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF24262E),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF2F323C), width: 0.8),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.star_rounded,
                    color: AppTheme.ratingGold,
                    size: 14,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    movie.rating.toString(),
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
    }
  }

  Widget _buildMovieActionMenu(BuildContext context) {
    final movieProvider = Provider.of<MovieProvider>(context, listen: false);

    return Material(
      color: Colors.transparent,
      child: PopupMenuButton<int>(
        icon: const Icon(
          Icons.more_horiz_rounded,
          color: AppTheme.textMuted,
          size: 20,
        ),
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        itemBuilder: (context) => [
          PopupMenuItem<int>(
            value: 0,
            child: Row(
              children: [
                const Icon(
                  Icons.circle_outlined,
                  color: Colors.white70,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text('Belum Ditonton', style: GoogleFonts.outfit(fontSize: 14)),
              ],
            ),
          ),
          PopupMenuItem<int>(
            value: 1,
            child: Row(
              children: [
                const Icon(Icons.circle, color: AppTheme.accentRed, size: 18),
                const SizedBox(width: 8),
                Text(
                  'Sedang Ditonton',
                  style: GoogleFonts.outfit(fontSize: 14),
                ),
              ],
            ),
          ),
          PopupMenuItem<int>(
            value: 2,
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  color: Color(0xFF81C784),
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  'Selesai Ditonton',
                  style: GoogleFonts.outfit(fontSize: 14),
                ),
              ],
            ),
          ),
          const PopupMenuDivider(),
          PopupMenuItem<int>(
            value: 3,
            child: Row(
              children: [
                const Icon(
                  Icons.delete_outline_rounded,
                  color: AppTheme.accentRed,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  'Hapus dari Stack',
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: AppTheme.accentRed,
                  ),
                ),
              ],
            ),
          ),
        ],
        onSelected: (value) {
          switch (value) {
            case 0:
              movieProvider.updateMovieStatus(
                movie.id,
                WatchStatus.belumDitonton,
              );
              break;
            case 1:
              _showProgressSlider(context, movieProvider);
              break;
            case 2:
              _showRatingInput(context, movieProvider);
              break;
            case 3:
              movieProvider.deleteMovie(movie.id);
              break;
          }
        },
      ),
    );
  }

  void _showProgressSlider(BuildContext context, MovieProvider provider) {
    double tempProgress = movie.progress;
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.cardBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 20.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Atur Progress Tontonan',
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Berapa banyak bagian dari "${movie.title}" yang sudah Anda tonton?',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: AppTheme.textMuted,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Progress:',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '${(tempProgress * 100).toInt()}%',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.peachText,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: tempProgress,
                    activeColor: AppTheme.accentRed,
                    inactiveColor: const Color(0xFF2C2D35),
                    onChanged: (value) {
                      setModalState(() {
                        tempProgress = value;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        provider.updateMovieStatus(
                          movie.id,
                          WatchStatus.sedangDitonton,
                          progress: tempProgress,
                        );
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentRed,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        'Simpan',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showRatingInput(BuildContext context, MovieProvider provider) {
    double tempRating = movie.rating == 0.0 ? 4.0 : movie.rating;
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.cardBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 20.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Berikan Rating',
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Bagaimana penilaian Anda untuk film "${movie.title}"?',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: AppTheme.textMuted,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Rating Anda:',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: AppTheme.ratingGold,
                            size: 22,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            tempRating.toStringAsFixed(1),
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.ratingGold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Slider(
                    value: tempRating,
                    min: 1.0,
                    max: 10.0,
                    divisions: 18,
                    activeColor: AppTheme.ratingGold,
                    inactiveColor: const Color(0xFF2C2D35),
                    onChanged: (value) {
                      setModalState(() {
                        tempRating = value;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        final updatedMovie = movie.copyWith(
                          rating: tempRating,
                          status: WatchStatus.selesaiDitonton,
                        );
                        final index = provider.watchlist.indexWhere(
                          (m) => m.id == movie.id,
                        );
                        if (index != -1) {
                          provider.watchlist[index] = updatedMovie;
                          provider.updateMovieStatus(
                            movie.id,
                            WatchStatus.selesaiDitonton,
                          );
                        }
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentRed,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        'Simpan & Selesai',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
