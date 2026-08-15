import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/tulu_data.dart';
import '../../core/services/pdf_service.dart';
import '../../models/tulu_character.dart';
import '../../widgets/tulu_app_bar.dart';

/// Screen for selecting and generating printable PDF tracing worksheets.
class WorksheetScreen extends StatefulWidget {
  const WorksheetScreen({super.key});

  @override
  State<WorksheetScreen> createState() => _WorksheetScreenState();
}

class _WorksheetScreenState extends State<WorksheetScreen> {
  bool _isGenerating = false;

  Future<void> _generateWorksheet(
    String title,
    List<TuluCharacter> characters,
  ) async {
    setState(() => _isGenerating = true);
    try {
      await PdfService.previewAndPrint(
        characters: characters,
        title: title,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error generating PDF: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const TuluAppBar(
        title: 'Worksheets',
        subtitle: 'Print & practice offline',
      ),
      body: _isGenerating
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    color: AppColors.primary,
                    strokeWidth: 3,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Generating worksheet...',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Info card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.info.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.info.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: AppColors.info,
                          size: 22,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Generate printable A4 worksheets with Tulu characters for offline handwriting practice at home or school.',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    'Select a worksheet to print',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Worksheet options
                  _WorksheetCard(
                    title: 'Swaras (Vowels)',
                    subtitle: '${TuluData.swaras.length} vowel characters',
                    icon: Icons.abc_rounded,
                    color: AppColors.categoryGradients[0][0],
                    onTap: () => _generateWorksheet('Swaras', TuluData.swaras),
                  ),
                  const SizedBox(height: 12),
                  _WorksheetCard(
                    title: 'Vyanjanas (Consonants)',
                    subtitle: '${TuluData.vyanjanas.length} consonant characters',
                    icon: Icons.text_fields_rounded,
                    color: AppColors.categoryGradients[1][0],
                    onTap: () => _generateWorksheet('Vyanjanas', TuluData.vyanjanas),
                  ),
                  const SizedBox(height: 12),
                  _WorksheetCard(
                    title: 'Vowel Signs (Matras)',
                    subtitle: '${TuluData.vowelSigns.length} vowel sign characters',
                    icon: Icons.edit_rounded,
                    color: AppColors.categoryGradients[2][0],
                    onTap: () => _generateWorksheet('VowelSigns', TuluData.vowelSigns),
                  ),
                  const SizedBox(height: 12),
                  _WorksheetCard(
                    title: 'All Characters',
                    subtitle: '${TuluData.allCharacters.length} total characters',
                    icon: Icons.grid_view_rounded,
                    color: AppColors.primary,
                    onTap: () => _generateWorksheet('AllChars', TuluData.allCharacters),
                  ),
                ],
              ),
            ),
    );
  }
}

class _WorksheetCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _WorksheetCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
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
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: color.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.print_rounded,
                  color: color,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
