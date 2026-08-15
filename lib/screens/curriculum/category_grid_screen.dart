import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/storage_service.dart';
import '../../models/tulu_character.dart';
import '../../widgets/tulu_app_bar.dart';
import '../../widgets/star_rating_display.dart';
import '../tracing/tracing_screen.dart';

/// Displays a scrollable grid of all characters within a category,
/// showing completion status and star ratings.
class CategoryGridScreen extends StatefulWidget {
  final TuluCategory category;
  final List<TuluCharacter> characters;
  final String title;
  final String subtitle;
  final List<Color> gradientColors;

  const CategoryGridScreen({
    super.key,
    required this.category,
    required this.characters,
    required this.title,
    required this.subtitle,
    required this.gradientColors,
  });

  @override
  State<CategoryGridScreen> createState() => _CategoryGridScreenState();
}

class _CategoryGridScreenState extends State<CategoryGridScreen> {
  @override
  Widget build(BuildContext context) {
    final storage = StorageService();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: TuluAppBar(
        title: widget.title,
        subtitle: widget.subtitle,
      ),
      body: Column(
        children: [
          // Category header banner
          Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: widget.gradientColors.map(
                  (c) => c.withValues(alpha: 0.15),
                ).toList(),
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: widget.gradientColors.first.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: widget.gradientColors),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      '${widget.characters.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${widget.characters.length} Characters',
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Tap any character to start tracing',
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Character grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.78,
              ),
              itemCount: widget.characters.length,
              itemBuilder: (context, index) {
                final char = widget.characters[index];
                final stars = storage.getCharacterStars(char.codepoint);
                final isCompleted = stars > 0;

                return _CharacterTile(
                  character: char,
                  stars: stars,
                  isCompleted: isCompleted,
                  gradientColors: widget.gradientColors,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TracingScreen(
                          characters: widget.characters,
                          initialIndex: index,
                          categoryTitle: widget.title,
                        ),
                      ),
                    ).then((_) => setState(() {})); // Refresh on return
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CharacterTile extends StatelessWidget {
  final TuluCharacter character;
  final int stars;
  final bool isCompleted;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const _CharacterTile({
    required this.character,
    required this.stars,
    required this.isCompleted,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isCompleted
                ? gradientColors.first.withValues(alpha: 0.08)
                : AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isCompleted
                  ? gradientColors.first.withValues(alpha: 0.3)
                  : AppColors.surfaceBright,
              width: 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Tulu character
              Text(
                character.character,
                style: TextStyle(
                  fontFamily: 'TuluMallige',
                  fontSize: 28,
                  color: isCompleted
                      ? gradientColors.first
                      : AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              // Transliteration
              Text(
                character.transliteration,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: isCompleted
                      ? gradientColors.first.withValues(alpha: 0.8)
                      : AppColors.textMuted,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              // Star display
              if (isCompleted)
                StarRatingDisplay(
                  stars: stars,
                  size: 12,
                  animated: false,
                )
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (_) => Icon(
                    Icons.star_outline_rounded,
                    size: 12,
                    color: AppColors.starEmpty,
                  )),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
