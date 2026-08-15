import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:tulu_lipi_app/core/services/tracing_evaluator.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Empty strokes return 0 stars and failed status', () async {
    final result = await TracingEvaluator.evaluateTracing(
      canvasSize: const Size(300, 300),
      character: '𑎐',
      strokes: [],
      strokeWidth: 10,
    );

    expect(result.stars, 0);
    expect(result.isPassed, false);
  });

  test('Wild off-target strokes outside the letter are rejected', () async {
    // User draws lines way at the bottom corner away from the letter
    final offTargetStrokes = [
      [const Offset(10, 280), const Offset(50, 285), const Offset(100, 290)],
      [const Offset(100, 290), const Offset(150, 295), const Offset(200, 290)],
    ];

    final result = await TracingEvaluator.evaluateTracing(
      canvasSize: const Size(300, 300),
      character: '𑎐',
      strokes: offTargetStrokes,
      strokeWidth: 10,
    );

    // Accuracy should be very low and evaluation should fail
    expect(result.isPassed, false);
    expect(result.stars, 0);
  });
}
