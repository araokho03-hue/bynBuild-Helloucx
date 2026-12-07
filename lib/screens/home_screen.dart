import 'package:flutter/material.dart';
import 'learn_screen.dart';
import 'quiz_screen.dart';
import 'all_tables_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFF1A1A3E), Color(0xFF0F0F1E)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                const Text(
                  'جدول الضرب',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'تعلّم، العب، وتفوّق',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 40),
                _bigCard(
                  title: 'تعلّم',
                  subtitle: 'اختر رقمًا واستعرض جدوله',
                  icon: Icons.school_rounded,
                  colors: const [Color(0xFF6C63FF), Color(0xFF8B7FFF)],
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const LearnScreen())),
                ),
                const SizedBox(height: 16),
                _bigCard(
                  title: 'اختبر نفسك',
                  subtitle: 'أسئلة عشوائية وتحدي',
                  icon: Icons.psychology_rounded,
                  colors: const [Color(0xFFFF6B9D), Color(0xFFFF8FB1)],
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const QuizScreen())),
                ),
                const SizedBox(height: 16),
                _bigCard(
                  title: 'الجدول الكامل',
                  subtitle: 'كل الجداول في صفحة واحدة',
                  icon: Icons.grid_view_rounded,
                  colors: const [Color(0xFF00D4AA), Color(0xFF00E5C0)],
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const AllTablesScreen())),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bigCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Color> colors,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: colors.first.withOpacity(0.35),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: Colors.white, size: 34),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_left, color: Colors.white, size: 26),
          ],
        ),
      ),
    );
  }
}
