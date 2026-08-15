import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/tulu_data.dart';
import '../../core/services/storage_service.dart';
import '../../models/lesson_model.dart';
import '../../models/tulu_character.dart';
import '../../widgets/tulu_app_bar.dart';
import '../tracing/tracing_screen.dart';
import '../quiz/quiz_screen.dart';

/// Academic curriculum screen displaying levels (Class 1, Class 2, Class 3)
/// with progressive lesson unlocking and periodic examinations.
class LessonLevelsScreen extends StatefulWidget {
  const LessonLevelsScreen({super.key});

  @override
  State<LessonLevelsScreen> createState() => _LessonLevelsScreenState();
}

class _LessonLevelsScreenState extends State<LessonLevelsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<LessonModel> _getLessonsForLevel(int level) {
    switch (level) {
      case 1:
        // Class 1: Foundational Vowels (Swaras) & Basic Consonants
        return [
          LessonModel(
            id: 'l1_1',
            title: 'Lesson 1: Primary Vowels',
            subtitle: 'Learn 𑎀 (A), 𑎁 (AA), 𑎂 (I), 𑎃 (II)',
            levelNumber: 1,
            lessonNumber: 1,
            characters: TuluData.swaras.take(4).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l1_2',
            title: 'Lesson 2: Secondary Vowels',
            subtitle: 'Learn 𑎄 (U), 𑎅 (UU), 𑎆 (R), 𑎊 (E)',
            levelNumber: 1,
            lessonNumber: 2,
            characters: TuluData.swaras.skip(4).take(4).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l1_3',
            title: 'Lesson 3: Diphthongs & Long Vowels',
            subtitle: 'Learn 𑎋 (EE), 𑎌 (AI), 𑎍 (O), 𑎎 (OO), 𑎏 (AU)',
            levelNumber: 1,
            lessonNumber: 3,
            characters: TuluData.swaras.skip(8).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l1_4',
            title: 'Lesson 4: Ka-Varga Consonants',
            subtitle: 'Learn 𑎐 (KA), 𑎑 (KHA), 𑎒 (GA), 𑎓 (GHA), 𑎔 (NGA)',
            levelNumber: 1,
            lessonNumber: 4,
            characters: TuluData.vyanjanas.take(5).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l1_5',
            title: 'Lesson 5: Cha-Varga Consonants',
            subtitle: 'Learn 𑎕 (CA), 𑎖 (CHA), 𑎗 (JA), 𑎘 (JHA), 𑎙 (NYA)',
            levelNumber: 1,
            lessonNumber: 5,
            characters: TuluData.vyanjanas.skip(5).take(5).toList(),
            isUnlocked: true,
          ),
        ];
      case 2:
        // Class 2: Retroflex, Dental & Labial Consonants
        return [
          LessonModel(
            id: 'l2_1',
            title: 'Lesson 6: Ta-Varga (Retroflex)',
            subtitle: 'Learn 𑎚 (TTA), 𑎛 (TTHA), 𑎜 (DDA), 𑎝 (DDHA), 𑎞 (NNA)',
            levelNumber: 2,
            lessonNumber: 1,
            characters: TuluData.vyanjanas.skip(10).take(5).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l2_2',
            title: 'Lesson 7: Ta-Varga (Dental)',
            subtitle: 'Learn 𑎟 (TA), 𑎠 (THA), 𑎡 (DA), 𑎢 (DHA), 𑎣 (NA)',
            levelNumber: 2,
            lessonNumber: 2,
            characters: TuluData.vyanjanas.skip(15).take(5).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l2_3',
            title: 'Lesson 8: Pa-Varga (Labial)',
            subtitle: 'Learn 𑎤 (PA), 𑎥 (PHA), 𑎦 (BA), 𑎧 (BHA), 𑎨 (MA)',
            levelNumber: 2,
            lessonNumber: 3,
            characters: TuluData.vyanjanas.skip(20).take(5).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l2_4',
            title: 'Lesson 9: Semi-Vowels & Liquids',
            subtitle: 'Learn 𑎩 (YA), 𑎪 (RA), 𑎫 (RRA), 𑎬 (LA), 𑎭 (LLA)',
            levelNumber: 2,
            lessonNumber: 4,
            characters: TuluData.vyanjanas.skip(25).take(5).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l2_5',
            title: 'Lesson 10: Sibilants & Tulu Numerals',
            subtitle: 'Learn 𑎰 (SHA), 𑎱 (SSA), 𑎲 (SA), 𑎳 (HA) + Numerals',
            levelNumber: 2,
            lessonNumber: 5,
            characters: [
              ...TuluData.vyanjanas.skip(30),
              ...TuluData.specialSigns.where((c) => c.category == TuluCategory.numeral),
            ],
            isUnlocked: true,
          ),
        ];
      case 3:
      default:
        // Class 3: Gunithakshara (Matras) & Advanced Conjuncts
        return [
          LessonModel(
            id: 'l3_1',
            title: 'Lesson 11: Basic Vowel Signs',
            subtitle: 'Learn 𑎷 (AA sign), 𑎸 (I sign), 𑎹 (II sign), 𑎺 (U sign)',
            levelNumber: 3,
            lessonNumber: 1,
            characters: TuluData.vowelSigns.take(4).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l3_2',
            title: 'Lesson 12: Complex Vowel Signs',
            subtitle: 'Learn 𑎻 (UU), 𑎼 (R), 𑏀 (E), 𑏁 (EE), 𑏂 (AI)',
            levelNumber: 3,
            lessonNumber: 2,
            characters: TuluData.vowelSigns.skip(4).take(5).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l3_3',
            title: 'Lesson 13: Anusvara, Visarga & Virama',
            subtitle: 'Learn 𑏈 (Am), 𑏉 (Ah), 𑏊 (Halant/Virama)',
            levelNumber: 3,
            lessonNumber: 3,
            characters: TuluData.vowelSigns.skip(15).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l3_4',
            title: 'Lesson 14: Special Script Marks',
            subtitle: 'Learn 𑏌 (Jihvamuliya), 𑏍 (Upadhmaniya), 𑏎 (Siddham)',
            levelNumber: 3,
            lessonNumber: 4,
            characters: TuluData.specialSigns.where((c) => c.category == TuluCategory.kootezhuthu).toList(),
            isUnlocked: true,
          ),
          LessonModel(
            id: 'l3_5',
            title: 'Lesson 15: Mastery & Word Composition',
            subtitle: 'Comprehensive review across all character categories',
            levelNumber: 3,
            lessonNumber: 5,
            characters: [
              TuluData.swaras.first,
              TuluData.vyanjanas.first,
              TuluData.vowelSigns.first,
            ],
            isUnlocked: true,
          ),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const TuluAppBar(
        title: 'Curriculum & Classes',
        subtitle: 'Class 1 to Class 3 structured lessons',
      ),
      body: Column(
        children: [
          // Tab bar for Classes
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.surfaceBright),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryLight],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: AppColors.textSecondary,
              labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              tabs: const [
                Tab(text: 'Class 1 (Basic)'),
                Tab(text: 'Class 2 (Inter)'),
                Tab(text: 'Class 3 (Adv)'),
              ],
            ),
          ),

          // Tab View
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildLessonList(1),
                _buildLessonList(2),
                _buildLessonList(3),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonList(int level) {
    final lessons = _getLessonsForLevel(level);
    final storage = StorageService();

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      physics: const BouncingScrollPhysics(),
      itemCount: lessons.length + 1, // +1 for Quarterly Exam card
      itemBuilder: (context, index) {
        if (index == lessons.length) {
          // Quarterly Assessment Banner
          return _buildAssessmentCard(level);
        }

        final lesson = lessons[index];
        final completedChars = lesson.characters.where((c) => storage.isCharacterCompleted(c.codepoint)).length;
        final totalChars = lesson.characters.length;
        final isComplete = totalChars > 0 && completedChars == totalChars;

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _LessonCard(
            lesson: lesson,
            completedChars: completedChars,
            totalChars: totalChars,
            isComplete: isComplete,
            levelColor: AppColors.levelColors[level - 1],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TracingScreen(
                    characters: lesson.characters,
                    initialIndex: 0,
                    categoryTitle: lesson.title,
                  ),
                ),
              ).then((_) => setState(() {}));
            },
          ),
        );
      },
    );
  }

  Widget _buildAssessmentCard(int level) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accent.withValues(alpha: 0.15),
            AppColors.primary.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.accent.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.accent, AppColors.accentLight],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.assignment_turned_in_rounded, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quarterly Assessment - Class $level',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Evaluates all 5 lessons in this level',
                      style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuizScreen()),
              );
            },
            child: Container(
              width: double.infinity,
              height: 44,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.accent, AppColors.accentLight],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'Take Class Examination 📝',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  final LessonModel lesson;
  final int completedChars;
  final int totalChars;
  final bool isComplete;
  final Color levelColor;
  final VoidCallback onTap;

  const _LessonCard({
    required this.lesson,
    required this.completedChars,
    required this.totalChars,
    required this.isComplete,
    required this.levelColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final progress = totalChars > 0 ? completedChars / totalChars : 0.0;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isComplete
                  ? AppColors.success.withValues(alpha: 0.3)
                  : AppColors.surfaceBright,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              // Lesson number badge
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: levelColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    '${lesson.lessonNumber}',
                    style: TextStyle(
                      color: levelColor,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson.title,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      lesson.subtitle,
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 11,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(3),
                            child: LinearProgressIndicator(
                              value: progress,
                              backgroundColor: AppColors.surfaceBright,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                isComplete ? AppColors.success : levelColor,
                              ),
                              minHeight: 4,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$completedChars/$totalChars',
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Icon(
                isComplete ? Icons.check_circle_rounded : Icons.play_circle_fill_rounded,
                color: isComplete ? AppColors.success : levelColor,
                size: 26,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
