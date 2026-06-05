import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/movie_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/movw_logo.dart';
import '../providers/language_provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final movieProvider = Provider.of<MovieProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const MovWLogoText(fontSize: 26),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 12),

            Center(
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF1B1C20),
                  border: Border.all(color: AppTheme.accentRed, width: 2.5),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.accentRed.withOpacity(0.5),
                      blurRadius: 16,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    movieProvider.username.isNotEmpty
                        ? movieProvider.username[0].toUpperCase()
                        : 'C',
                    style: GoogleFonts.outfit(
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.peachText,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Text(
              movieProvider.username,
              style: GoogleFonts.outfit(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),

            Text(
              movieProvider.userEmail,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppTheme.peachText,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 28),

            Row(
              children: [
                _buildStatItem(
                  context,
                  movieProvider.watchedCount.toString(),
                  languageProvider.getText('watched'),
                  Colors.white,
                ),
                const SizedBox(width: 12),
                _buildStatItem(
                  context,
                  movieProvider.watchingCount.toString(),
                  languageProvider.getText('watching'),
                  AppTheme.accentRed,
                ),
                const SizedBox(width: 12),
                _buildStatItem(
                  context,
                  movieProvider.planToWatchCount.toString(),
                  languageProvider.getText('plan_to_watch'),
                  Colors.white,
                ),
              ],
            ),
            const SizedBox(height: 32),

            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF16171B),
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(color: const Color(0xFF24262E), width: 1.0),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Column(
                  children: [
                    _buildSettingsTile(
                      icon: Icons.settings_outlined,
                      title: languageProvider.getText('account_settings'),
                      onTap: () => _showTileMessage(
                        context,
                        languageProvider.getText('account_settings'),
                      ),
                    ),
                    _buildDivider(),
                    _buildSettingsTile(
                      icon: Icons.language_rounded,
                      title: languageProvider.getText('language'),
                      onTap: () => _showLanguageDialog(context),
                    ),
                    _buildDivider(),
                    _buildSettingsTile(
                      icon: Icons.notifications_none_rounded,
                      title: languageProvider.getText('notification_pref'),
                      onTap: () => _showTileMessage(
                        context,
                        languageProvider.getText('notification_pref'),
                      ),
                    ),
                    _buildDivider(),
                    _buildSettingsTile(
                      icon: Icons.verified_user_outlined,
                      title: languageProvider.getText('privacy_policy'),
                      onTap: () => _showTileMessage(
                        context,
                        languageProvider.getText('privacy_policy'),
                      ),
                    ),
                    _buildDivider(),
                    _buildSettingsTile(
                      icon: Icons.help_outline_rounded,
                      title: languageProvider.getText('help_center'),
                      onTap: () => _showTileMessage(
                        context,
                        languageProvider.getText('help_center'),
                      ),
                    ),
                    _buildDivider(),
                    _buildSettingsTile(
                      icon: Icons.feedback_outlined,
                      title: languageProvider.getText('send_feedback'),
                      onTap: () => _showFeedbackDialog(context),
                    ),
                    _buildDivider(),
                    _buildSettingsTile(
                      icon: Icons.logout_rounded,
                      title: languageProvider.getText('log_out'),
                      isDestructive: true,
                      onTap: () {
                        movieProvider.logout();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String value,
    String label,
    Color numberColor,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18.0),
        decoration: BoxDecoration(
          color: const Color(0xFF16171B),
          borderRadius: BorderRadius.circular(14.0),
          border: Border.all(color: const Color(0xFF24262E), width: 1.0),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: GoogleFonts.outfit(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: numberColor,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 11,
                color: AppTheme.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final color = isDestructive ? AppTheme.accentRed : Colors.white;

    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? AppTheme.accentRed : AppTheme.textMuted,
        size: 22,
      ),
      title: Text(
        title,
        style: GoogleFonts.outfit(
          fontSize: 16,
          fontWeight: isDestructive ? FontWeight.bold : FontWeight.w500,
          color: color,
        ),
      ),
      trailing: isDestructive
          ? null
          : const Icon(
              Icons.chevron_right_rounded,
              color: AppTheme.textMuted,
              size: 20,
            ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      hoverColor: Colors.white10,
    );
  }

  Widget _buildDivider() {
    return const Divider(
      color: Color(0xFF24262E),
      height: 1,
      thickness: 1,
      indent: 20,
      endIndent: 20,
    );
  }

  void _showFeedbackDialog(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(
      context,
      listen: false,
    );
    final TextEditingController nameController = TextEditingController();
    final TextEditingController feedbackController = TextEditingController();
    bool isSubmitting = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1B1C20),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 24,
                right: 24,
                top: 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    languageProvider.getText('feedback_title'),
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: nameController,
                    style: GoogleFonts.inter(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: languageProvider.getText('feedback_name_hint'),
                      hintStyle: GoogleFonts.inter(color: AppTheme.textMuted),
                      filled: true,
                      fillColor: const Color(0xFF24262E),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: feedbackController,
                    maxLines: 5,
                    style: GoogleFonts.inter(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: languageProvider.getText('feedback_hint'),
                      hintStyle: GoogleFonts.inter(color: AppTheme.textMuted),
                      filled: true,
                      fillColor: const Color(0xFF24262E),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isSubmitting
                          ? null
                          : () async {
                              final name = nameController.text.trim();
                              final text = feedbackController.text.trim();
                              if (name.isEmpty || text.isEmpty) return;

                              setModalState(() {
                                isSubmitting = true;
                              });

                              try {
                                final response = await http.post(
                                  Uri.parse('https://formspree.io/f/xkoervrp'),
                                  headers: {'Content-Type': 'application/json'},
                                  body: jsonEncode({
                                    'name': name,
                                    'message': text,
                                    'to_email': 'bagaswahyu9876@gmail.com',
                                  }),
                                );

                                if (context.mounted) {
                                  Navigator.pop(context);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        languageProvider.getText(
                                          'feedback_success',
                                        ),
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  setModalState(() {
                                    isSubmitting = false;
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        languageProvider.getText(
                                          'feedback_failed',
                                        ),
                                      ),
                                      backgroundColor: AppTheme.accentRed,
                                    ),
                                  );
                                }
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentRed,
                        disabledBackgroundColor: AppTheme.accentRed.withOpacity(
                          0.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: isSubmitting
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              languageProvider.getText('feedback_submit'),
                              style: GoogleFonts.outfit(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showTileMessage(BuildContext context, String title) {}

  void _showLanguageDialog(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(
      context,
      listen: false,
    );
    final currentCode = languageProvider.currentLanguageCode;

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1B1C20),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  languageProvider.getText('select_language'),
                  style: GoogleFonts.outfit(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildLanguageOption(
                context,
                'English',
                'en-US',
                currentCode == 'en-US',
              ),
              _buildLanguageOption(
                context,
                'Bahasa Indonesia',
                'id-ID',
                currentCode == 'id-ID',
              ),
              _buildLanguageOption(
                context,
                '日本語 (Jepang)',
                'ja-JP',
                currentCode == 'ja-JP',
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    String language,
    String code,
    bool isSelected,
  ) {
    return ListTile(
      title: Text(
        language,
        style: GoogleFonts.inter(
          color: isSelected ? AppTheme.accentRed : Colors.white,
          fontSize: 16,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check_circle_rounded, color: AppTheme.accentRed)
          : null,
      onTap: () {
        Navigator.pop(context);
        Provider.of<LanguageProvider>(
          context,
          listen: false,
        ).setLanguage(context, code);
      },
    );
  }
}
