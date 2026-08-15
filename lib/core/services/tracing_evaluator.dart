import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

class TracingResult {
  final double accuracy;     // 0.0 to 1.0: percentage of user strokes on the letter
  final double coverage;     // 0.0 to 1.0: percentage of the letter glyph covered
  final double overallScore; // 0.0 to 1.0: combined weighted accuracy & coverage
  final int stars;           // 0, 1, 2, or 3 stars
  final bool isPassed;       // true if accuracy and coverage reach threshold
  final String feedback;     // Kid-friendly feedback message

  const TracingResult({
    required this.accuracy,
    required this.coverage,
    required this.overallScore,
    required this.stars,
    required this.isPassed,
    required this.feedback,
  });
}

class TracingEvaluator {
  static const int _gridDim = 80; // 80x80 raster resolution for ultra-fast <5ms analysis

  /// Evaluates user drawing strokes against target Tulu glyph accurately and locally.
  static Future<TracingResult> evaluateTracing({
    required Size canvasSize,
    required String character,
    required List<List<Offset>> strokes,
    required double strokeWidth,
  }) async {
    if (strokes.isEmpty || canvasSize.width <= 0 || canvasSize.height <= 0) {
      return const TracingResult(
        accuracy: 0.0,
        coverage: 0.0,
        overallScore: 0.0,
        stars: 0,
        isPassed: false,
        feedback: 'Please draw on the canvas to trace the letter.',
      );
    }

    final double scaleX = _gridDim / canvasSize.width;
    final double scaleY = _gridDim / canvasSize.height;

    // ── 1. Rasterize target glyph onto offscreen mask ──
    final glyphRecorder = ui.PictureRecorder();
    final glyphCanvas = Canvas(
      glyphRecorder,
      Rect.fromLTWH(0, 0, _gridDim.toDouble(), _gridDim.toDouble()),
    );
    glyphCanvas.scale(scaleX, scaleY);

    final textPainter = TextPainter(
      text: TextSpan(
        text: character,
        style: TextStyle(
          fontFamily: 'TuluMallige',
          fontSize: canvasSize.width * 0.55,
          color: const Color(0xFFFFFFFF),
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      glyphCanvas,
      Offset(
        (canvasSize.width - textPainter.width) / 2,
        (canvasSize.height - textPainter.height) / 2,
      ),
    );

    final glyphPicture = glyphRecorder.endRecording();
    final glyphImage = await glyphPicture.toImage(_gridDim, _gridDim);
    final glyphBytes = await glyphImage.toByteData(
      format: ui.ImageByteFormat.rawRgba,
    );

    // ── 2. Rasterize user strokes onto offscreen mask ──
    final userRecorder = ui.PictureRecorder();
    final userCanvas = Canvas(
      userRecorder,
      Rect.fromLTWH(0, 0, _gridDim.toDouble(), _gridDim.toDouble()),
    );
    userCanvas.scale(scaleX, scaleY);

    final userPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (final stroke in strokes) {
      if (stroke.length < 2) continue;
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (int i = 1; i < stroke.length; i++) {
        final p0 = stroke[i - 1];
        final p1 = stroke[i];
        final mid = Offset((p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
        path.quadraticBezierTo(p0.dx, p0.dy, mid.dx, mid.dy);
      }
      userCanvas.drawPath(path, userPaint);
    }

    final userPicture = userRecorder.endRecording();
    final userImage = await userPicture.toImage(_gridDim, _gridDim);
    final userBytes = await userImage.toByteData(
      format: ui.ImageByteFormat.rawRgba,
    );

    if (glyphBytes == null || userBytes == null) {
      return const TracingResult(
        accuracy: 0.0,
        coverage: 0.0,
        overallScore: 0.0,
        stars: 0,
        isPassed: false,
        feedback: 'Unable to analyze strokes.',
      );
    }

    // ── 3. Parse Boolean masks ──
    final glyphMask = List.generate(
      _gridDim,
      (_) => List<bool>.filled(_gridDim, false),
    );
    final userMask = List.generate(
      _gridDim,
      (_) => List<bool>.filled(_gridDim, false),
    );

    int totalGlyphPixels = 0;
    int totalUserPixels = 0;

    for (int y = 0; y < _gridDim; y++) {
      for (int x = 0; x < _gridDim; x++) {
        final index = (y * _gridDim + x) * 4;
        // Check Alpha channel (> 30 threshold)
        final glyphAlpha = glyphBytes.getUint8(index + 3);
        if (glyphAlpha > 30) {
          glyphMask[y][x] = true;
          totalGlyphPixels++;
        }

        final userAlpha = userBytes.getUint8(index + 3);
        if (userAlpha > 30) {
          userMask[y][x] = true;
          totalUserPixels++;
        }
      }
    }

    // If glyph is empty (fallback), pass
    if (totalGlyphPixels == 0) {
      return const TracingResult(
        accuracy: 0.8,
        coverage: 0.8,
        overallScore: 0.8,
        stars: 2,
        isPassed: true,
        feedback: 'Good job!',
      );
    }

    if (totalUserPixels == 0) {
      return const TracingResult(
        accuracy: 0.0,
        coverage: 0.0,
        overallScore: 0.0,
        stars: 0,
        isPassed: false,
        feedback: 'No strokes detected. Please trace the letter.',
      );
    }

    // ── 4. Dilate glyph mask for child-friendly tolerance (radius 3) ──
    const int toleranceRadius = 3;
    final dilatedGlyphMask = List.generate(
      _gridDim,
      (_) => List<bool>.filled(_gridDim, false),
    );

    for (int y = 0; y < _gridDim; y++) {
      for (int x = 0; x < _gridDim; x++) {
        if (glyphMask[y][x]) {
          for (int dy = -toleranceRadius; dy <= toleranceRadius; dy++) {
            for (int dx = -toleranceRadius; dx <= toleranceRadius; dx++) {
              final ny = y + dy;
              final nx = x + dx;
              if (ny >= 0 && ny < _gridDim && nx >= 0 && nx < _gridDim) {
                dilatedGlyphMask[ny][nx] = true;
              }
            }
          }
        }
      }
    }

    // ── 5. Compute Accuracy (Precision) & Coverage (Recall) ──
    int validUserHits = 0;
    int coveredGlyphPixels = 0;

    for (int y = 0; y < _gridDim; y++) {
      for (int x = 0; x < _gridDim; x++) {
        final isUser = userMask[y][x];
        final isGlyph = glyphMask[y][x];
        final isNearGlyph = dilatedGlyphMask[y][x];

        if (isUser && isNearGlyph) {
          validUserHits++;
        }

        if (isGlyph) {
          // Check if any user stroke is near this glyph pixel
          bool hit = false;
          for (int dy = -toleranceRadius; dy <= toleranceRadius && !hit; dy++) {
            for (int dx = -toleranceRadius; dx <= toleranceRadius && !hit; dx++) {
              final ny = y + dy;
              final nx = x + dx;
              if (ny >= 0 && ny < _gridDim && nx >= 0 && nx < _gridDim) {
                if (userMask[ny][nx]) {
                  hit = true;
                }
              }
            }
          }
          if (hit) {
            coveredGlyphPixels++;
          }
        }
      }
    }

    // Accuracy: What % of the user's strokes were actually on / near the letter
    final double accuracy = (validUserHits / totalUserPixels).clamp(0.0, 1.0);

    // Coverage: What % of the letter's lines did the user trace
    final double coverage = (coveredGlyphPixels / totalGlyphPixels).clamp(0.0, 1.0);

    // Combined score: Weighted average with heavy penalty for wild off-target scribbling
    double overallScore = (accuracy * 0.45) + (coverage * 0.55);

    // If user drew mostly outside the character (e.g. accuracy < 25%), strict fail!
    if (accuracy < 0.25 || coverage < 0.20) {
      overallScore = math.min(overallScore, 0.25);
    }

    int stars = 0;
    bool isPassed = false;
    String feedback = '';

    if (overallScore >= 0.80 && accuracy >= 0.60 && coverage >= 0.70) {
      stars = 3;
      isPassed = true;
      feedback = '✨ Perfect Tracing! Beautiful handwriting!';
    } else if (overallScore >= 0.55 && accuracy >= 0.45 && coverage >= 0.45) {
      stars = 2;
      isPassed = true;
      feedback = '🎉 Great Job! Very accurate tracing!';
    } else if (overallScore >= 0.35 && accuracy >= 0.30 && coverage >= 0.30) {
      stars = 1;
      isPassed = true;
      feedback = '👍 Good Attempt! Practice more to get 3 stars.';
    } else {
      stars = 0;
      isPassed = false;
      if (accuracy < 0.30 && totalUserPixels > 100) {
        feedback = '❌ Scribbles detected outside the letter! Trace inside the lines ✍️';
      } else if (coverage < 0.30) {
        feedback = '⚠️ Incomplete! Please trace the entire letter shape.';
      } else {
        feedback = '✍️ Try again! Follow the shape of the letter carefully.';
      }
    }

    return TracingResult(
      accuracy: accuracy,
      coverage: coverage,
      overallScore: overallScore,
      stars: stars,
      isPassed: isPassed,
      feedback: feedback,
    );
  }
}
