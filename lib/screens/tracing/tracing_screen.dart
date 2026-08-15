import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/audio_service.dart';
import '../../core/services/storage_service.dart';
import '../../core/services/tracing_evaluator.dart';
import '../../models/tulu_character.dart';
import '../../widgets/star_rating_display.dart';
import '../../widgets/tulu_app_bar.dart';

class TracingScreen extends StatefulWidget {
  final List<TuluCharacter> characters;
  final int initialIndex;
  final String categoryTitle;

  const TracingScreen({
    super.key,
    required this.characters,
    required this.initialIndex,
    required this.categoryTitle,
  });

  @override
  State<TracingScreen> createState() => _TracingScreenState();
}

class _TracingScreenState extends State<TracingScreen>
    with TickerProviderStateMixin {
  late int _currentIndex;
  late ConfettiController _confettiController;
  late AnimationController _glowController;
  late AnimationController _guideController;

  // Drawing state
  final List<List<Offset>> _strokes = [];
  List<Offset> _currentStroke = [];
  int _selectedColorIndex = 0;
  final double _strokeWidth = 10.0;
  bool _isCompleted = false;
  bool _isEvaluating = false;
  int _starsEarned = 0;
  bool _showGuide = true;
  Size _canvasSize = const Size(300, 300);

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _guideController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _glowController.dispose();
    _guideController.dispose();
    super.dispose();
  }

  TuluCharacter get _currentChar => widget.characters[_currentIndex];

  void _onPanStart(DragStartDetails details) {
    if (_isCompleted || _isEvaluating) return;
    setState(() {
      _currentStroke = [details.localPosition];
      _showGuide = false;
    });
    AudioService().playSfx(SfxType.strokeStart);
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_isCompleted || _isEvaluating) return;
    setState(() {
      _currentStroke.add(details.localPosition);
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (_isCompleted || _isEvaluating || _currentStroke.isEmpty) return;
    setState(() {
      _strokes.add(List.from(_currentStroke));
      _currentStroke = [];
    });
    AudioService().playSfx(SfxType.strokeComplete);
  }

  void _clearCanvas() {
    setState(() {
      _strokes.clear();
      _currentStroke.clear();
      _isCompleted = false;
      _starsEarned = 0;
      _showGuide = true;
    });
  }

  void _undoLastStroke() {
    if (_strokes.isNotEmpty && !_isCompleted) {
      setState(() {
        _strokes.removeLast();
      });
    }
  }

  Future<void> _evaluateAndComplete() async {
    if (_strokes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please trace the letter on the canvas first! ✍️'),
          duration: Duration(seconds: 2),
          backgroundColor: AppColors.surfaceBright,
        ),
      );
      return;
    }

    setState(() => _isEvaluating = true);

    // Run local Computer Vision intersection algorithm
    final result = await TracingEvaluator.evaluateTracing(
      canvasSize: _canvasSize,
      character: _currentChar.character,
      strokes: _strokes,
      strokeWidth: _strokeWidth,
    );

    if (!mounted) return;

    setState(() {
      _isEvaluating = false;
      _starsEarned = result.stars;
      _isCompleted = result.isPassed;
    });

    if (result.isPassed) {
      StorageService().setCharacterStars(_currentChar.codepoint, result.stars);
      _confettiController.play();
      AudioService().playSfx(SfxType.letterComplete);
    } else {
      AudioService().playSfx(SfxType.error);
    }

    _showEvaluationModal(result);
  }

  void _showEvaluationModal(TracingResult result) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        final isPass = result.isPassed;
        final accuracyPct = (result.accuracy * 100).toInt();
        final coveragePct = (result.coverage * 100).toInt();

        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: isPass
                    ? AppColors.success.withValues(alpha: 0.5)
                    : AppColors.error.withValues(alpha: 0.5),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: isPass
                      ? AppColors.success.withValues(alpha: 0.2)
                      : AppColors.error.withValues(alpha: 0.2),
                  blurRadius: 30,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top Icon / Emoji
                Text(
                  isPass
                      ? (result.stars == 3 ? '🏆' : '🎉')
                      : '✍️',
                  style: const TextStyle(fontSize: 48),
                ),
                const SizedBox(height: 12),

                // Title
                Text(
                  isPass
                      ? (result.stars == 3
                          ? 'Perfect Tracing!'
                          : result.stars == 2
                              ? 'Great Job!'
                              : 'Good Attempt!')
                      : 'Needs Practice!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: isPass ? AppColors.textPrimary : AppColors.error,
                  ),
                ),
                const SizedBox(height: 6),

                // Character subtitle
                Text(
                  'Letter: ${_currentChar.transliteration} (${_currentChar.character})',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16),

                // Star Rating
                StarRatingDisplay(stars: result.stars, size: 38),
                const SizedBox(height: 20),

                // Metrics Breakdown Card
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceBright,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      // Accuracy Row
                      Row(
                        children: [
                          const Icon(
                            Icons.adjust_rounded,
                            size: 18,
                            color: AppColors.accent,
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Accuracy (In lines):',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '$accuracyPct%',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: accuracyPct >= 60
                                  ? AppColors.success
                                  : AppColors.error,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Coverage Row
                      Row(
                        children: [
                          const Icon(
                            Icons.brush_rounded,
                            size: 18,
                            color: AppColors.primaryLight,
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Coverage (Completed):',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '$coveragePct%',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: coveragePct >= 60
                                  ? AppColors.success
                                  : AppColors.warning,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Feedback Text
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isPass
                        ? AppColors.success.withValues(alpha: 0.1)
                        : AppColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    result.feedback,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isPass ? AppColors.success : AppColors.error,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Action Buttons
                Row(
                  children: [
                    // Retry Button
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(ctx);
                          _clearCanvas();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceBright,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.refresh_rounded,
                                  size: 18,
                                  color: AppColors.textPrimary,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Try Again',
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    if (isPass &&
                        _currentIndex < widget.characters.length - 1) ...[
                      const SizedBox(width: 12),
                      // Next Button
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(ctx);
                            _nextCharacter();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.primary,
                                  AppColors.primaryLight,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withValues(alpha: 0.4),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Next Letter',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _nextCharacter() {
    if (_currentIndex < widget.characters.length - 1) {
      setState(() {
        _currentIndex++;
        _strokes.clear();
        _currentStroke.clear();
        _isCompleted = false;
        _starsEarned = 0;
        _showGuide = true;
      });
    }
  }

  void _prevCharacter() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
        _strokes.clear();
        _currentStroke.clear();
        _isCompleted = false;
        _starsEarned = 0;
        _showGuide = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: TuluAppBar(
        title: widget.categoryTitle,
        subtitle: '${_currentIndex + 1} / ${widget.characters.length}',
        actions: [
          IconButton(
            onPressed: _clearCanvas,
            icon: const Icon(
              Icons.refresh_rounded,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              // Character info header
              _buildCharacterInfo(),

              // Tracing canvas
              Expanded(child: _buildTracingCanvas()),

              // Bottom controls
              _buildBottomControls(),
            ],
          ),

          // Confetti overlay
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: math.pi / 2,
              maxBlastForce: 15,
              minBlastForce: 5,
              emissionFrequency: 0.06,
              numberOfParticles: 25,
              gravity: 0.15,
              colors: AppColors.brushColors,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCharacterInfo() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          // Tulu character badge
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Text(
                _currentChar.character,
                style: const TextStyle(
                  fontFamily: 'TuluMallige',
                  fontSize: 30,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _currentChar.transliteration,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (_starsEarned > 0) ...[
                      const SizedBox(width: 8),
                      StarRatingDisplay(stars: _starsEarned, size: 16),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  _currentChar.phonetic,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _EquivalentChip(
                      label: 'ಕನ್ನಡ',
                      value: _currentChar.kannadaEquivalent,
                    ),
                    const SizedBox(width: 8),
                    _EquivalentChip(
                      label: 'മലയാളം',
                      value: _currentChar.malayalamEquivalent,
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Audio replay button
          GestureDetector(
            onTap: () {
              AudioService().playSfx(SfxType.tap);
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.volume_up_rounded,
                color: AppColors.accent,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTracingCanvas() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.canvasBackground,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.surfaceBright,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: LayoutBuilder(
          builder: (context, constraints) {
            _canvasSize = Size(constraints.maxWidth, constraints.maxHeight);
            return GestureDetector(
              onPanStart: _onPanStart,
              onPanUpdate: _onPanUpdate,
              onPanEnd: _onPanEnd,
              child: CustomPaint(
                painter: _TracingCanvasPainter(
                  strokes: _strokes,
                  currentStroke: _currentStroke,
                  character: _currentChar.character,
                  brushColor: AppColors.brushColors[_selectedColorIndex],
                  strokeWidth: _strokeWidth,
                  showGuide: _showGuide,
                  glowAnimation: _glowController,
                  guideAnimation: _guideController,
                ),
                size: Size(constraints.maxWidth, constraints.maxHeight),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBottomControls() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Brush color palette
          SizedBox(
            height: 40,
            child: Row(
              children: [
                // Undo button
                _ToolButton(
                  icon: Icons.undo_rounded,
                  onTap: _undoLastStroke,
                ),
                const SizedBox(width: 8),

                // Color circles
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: AppColors.brushColors.length,
                    itemBuilder: (context, index) {
                      final isSelected = index == _selectedColorIndex;
                      final color = AppColors.brushColors[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() => _selectedColorIndex = index);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: isSelected ? 36 : 28,
                          height: isSelected ? 36 : 28,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected ? Colors.white : Colors.transparent,
                              width: 2.5,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: color.withValues(alpha: 0.6),
                                      blurRadius: 8,
                                      spreadRadius: 2,
                                    ),
                                  ]
                                : null,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Clear button
                _ToolButton(
                  icon: Icons.delete_outline_rounded,
                  onTap: _clearCanvas,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Navigation & Action buttons
          Row(
            children: [
              // Previous
              _NavButton(
                icon: Icons.arrow_back_ios_new_rounded,
                enabled: _currentIndex > 0,
                onTap: _prevCharacter,
              ),
              const SizedBox(width: 12),

              // Done / Evaluate button
              Expanded(
                child: GestureDetector(
                  onTap: _isEvaluating ? null : _evaluateAndComplete,
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: _strokes.isNotEmpty && !_isCompleted
                          ? const LinearGradient(
                              colors: [
                                AppColors.success,
                                Color(0xFF48BB78),
                              ],
                            )
                          : _isCompleted
                              ? LinearGradient(
                                  colors: [
                                    AppColors.surfaceBright,
                                    AppColors.surfaceBright,
                                  ],
                                )
                              : null,
                      color: _strokes.isEmpty && !_isCompleted
                          ? AppColors.surfaceBright
                          : null,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: _strokes.isNotEmpty && !_isCompleted
                          ? [
                              BoxShadow(
                                color: AppColors.success.withValues(alpha: 0.4),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: _isEvaluating
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _isCompleted
                                      ? Icons.check_circle_rounded
                                      : Icons.done_all_rounded,
                                  color: _strokes.isNotEmpty
                                      ? Colors.white
                                      : AppColors.textMuted,
                                  size: 22,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _isCompleted
                                      ? 'Completed! ✨'
                                      : 'Done',
                                  style: TextStyle(
                                    color: _strokes.isNotEmpty
                                        ? Colors.white
                                        : AppColors.textMuted,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Next
              _NavButton(
                icon: Icons.arrow_forward_ios_rounded,
                enabled: _currentIndex < widget.characters.length - 1,
                onTap: _nextCharacter,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Canvas Painter ──────────────────────────────────

class _TracingCanvasPainter extends CustomPainter {
  final List<List<Offset>> strokes;
  final List<Offset> currentStroke;
  final String character;
  final Color brushColor;
  final double strokeWidth;
  final bool showGuide;
  final AnimationController glowAnimation;
  final AnimationController guideAnimation;

  _TracingCanvasPainter({
    required this.strokes,
    required this.currentStroke,
    required this.character,
    required this.brushColor,
    required this.strokeWidth,
    required this.showGuide,
    required this.glowAnimation,
    required this.guideAnimation,
  }) : super(repaint: Listenable.merge([glowAnimation, guideAnimation]));

  @override
  void paint(Canvas canvas, Size size) {
    // ── Grid lines ──
    _drawGrid(canvas, size);

    // ── Ghost character (underlay) ──
    _drawGhostCharacter(canvas, size);

    // ── Guide animation dot ──
    if (showGuide && strokes.isEmpty) {
      _drawGuideAnimator(canvas, size);
    }

    // ── User strokes ──
    _drawStrokes(canvas);
  }

  void _drawGrid(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = AppColors.canvasGrid
      ..strokeWidth = 0.5;

    // Horizontal center line
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      gridPaint,
    );

    // Vertical center line
    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      gridPaint,
    );

    // Diagonal guides
    gridPaint.color = AppColors.canvasGrid.withValues(alpha: 0.3);
    canvas.drawLine(Offset.zero, Offset(size.width, size.height), gridPaint);
    canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), gridPaint);
  }

  void _drawGhostCharacter(Canvas canvas, Size size) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: character,
        style: TextStyle(
          fontFamily: 'TuluMallige',
          fontSize: size.width * 0.55,
          color: AppColors.ghostGlyph.withValues(
            alpha: 0.18 + glowAnimation.value * 0.12,
          ),
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        (size.height - textPainter.height) / 2,
      ),
    );
  }

  void _drawGuideAnimator(Canvas canvas, Size size) {
    final t = guideAnimation.value;
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radius = size.width * 0.2;

    final angle = t * 2 * math.pi;
    final dotX = cx + radius * math.cos(angle);
    final dotY = cy + radius * math.sin(angle) * 0.8;

    // Outer ripple
    final ripplePaint = Paint()
      ..color = AppColors.accent.withValues(alpha: (1 - t) * 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(Offset(dotX, dotY), 12 + t * 10, ripplePaint);

    // Center dot
    final dotPaint = Paint()
      ..color = AppColors.accent
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(dotX, dotY), 6, dotPaint);
  }

  void _drawStrokes(Canvas canvas) {
    final paint = Paint()
      ..color = brushColor
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    // Draw completed strokes
    for (final stroke in strokes) {
      if (stroke.length < 2) continue;
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (int i = 1; i < stroke.length; i++) {
        final p0 = stroke[i - 1];
        final p1 = stroke[i];
        final mid = Offset((p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
        path.quadraticBezierTo(p0.dx, p0.dy, mid.dx, mid.dy);
      }
      canvas.drawPath(path, paint);

      // Glow effect
      final glowPaint = Paint()
        ..color = brushColor.withValues(alpha: 0.2)
        ..strokeWidth = strokeWidth + 6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
      canvas.drawPath(path, glowPaint);
    }

    // Draw current (active) stroke
    if (currentStroke.length >= 2) {
      final path = Path()
        ..moveTo(currentStroke.first.dx, currentStroke.first.dy);
      for (int i = 1; i < currentStroke.length; i++) {
        final p0 = currentStroke[i - 1];
        final p1 = currentStroke[i];
        final mid = Offset((p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
        path.quadraticBezierTo(p0.dx, p0.dy, mid.dx, mid.dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TracingCanvasPainter old) => true;
}

// ─── Tool Widgets ────────────────────────────────────

class _ToolButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ToolButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.surfaceBright,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.textSecondary, size: 18),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _NavButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: enabled
              ? AppColors.surfaceBright
              : AppColors.surfaceBright.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(
          icon,
          color: enabled ? AppColors.textPrimary : AppColors.textMuted,
          size: 20,
        ),
      ),
    );
  }
}

class _EquivalentChip extends StatelessWidget {
  final String label;
  final String value;

  const _EquivalentChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.surfaceBright,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
