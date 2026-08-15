import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../models/tulu_character.dart';

/// Service for generating printable PDF tracing worksheets.
class PdfService {
  PdfService._();

  /// Generate a tracing worksheet PDF for a list of characters
  static Future<Uint8List> generateWorksheet({
    required List<TuluCharacter> characters,
    required String title,
  }) async {
    final pdf = pw.Document();

    // Process characters in pages of 6
    for (int page = 0; page < characters.length; page += 6) {
      final pageChars = characters.skip(page).take(6).toList();

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(40),
          build: (pw.Context context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Header
                pw.Container(
                  width: double.infinity,
                  padding: const pw.EdgeInsets.all(12),
                  decoration: pw.BoxDecoration(
                    color: PdfColor.fromHex('#6C3CE1'),
                    borderRadius: pw.BorderRadius.circular(8),
                  ),
                  child: pw.Column(
                    children: [
                      pw.Text(
                        'Tulu Lipi - $title',
                        style: pw.TextStyle(
                          fontSize: 20,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.white,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        'Practice Worksheet',
                        style: const pw.TextStyle(
                          fontSize: 12,
                          color: PdfColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 20),

                // Character boxes
                ...pageChars.map((char) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 12),
                  child: _buildCharacterRow(char),
                )),

                pw.Spacer(),

                // Footer
                pw.Center(
                  child: pw.Text(
                    'Page ${(page ~/ 6) + 1} of ${(characters.length / 6).ceil()} | Tulu Lipi Learning App',
                    style: const pw.TextStyle(
                      fontSize: 8,
                      color: PdfColors.grey600,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      );
    }

    return pdf.save();
  }

  static pw.Widget _buildCharacterRow(TuluCharacter char) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300, width: 0.5),
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          // Character display area
          pw.Container(
            width: 70,
            height: 70,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey400, width: 1),
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.Center(
              child: pw.Text(
                char.transliteration,
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
          ),
          pw.SizedBox(width: 12),

          // Info column
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                char.transliteration,
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                '${char.kannadaEquivalent}  ${char.malayalamEquivalent}',
                style: const pw.TextStyle(fontSize: 11),
              ),
              pw.Text(
                char.phonetic,
                style: const pw.TextStyle(
                  fontSize: 9,
                  color: PdfColors.grey600,
                ),
              ),
            ],
          ),
          pw.SizedBox(width: 12),

          // Practice boxes (4-line grid)
          pw.Expanded(
            child: pw.Row(
              children: List.generate(5, (i) => pw.Expanded(
                child: pw.Container(
                  height: 70,
                  margin: const pw.EdgeInsets.symmetric(horizontal: 2),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(
                      color: i == 0 ? PdfColors.purple200 : PdfColors.grey200,
                      width: i == 0 ? 1.5 : 0.5,
                    ),
                    borderRadius: pw.BorderRadius.circular(4),
                  ),
                  child: pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                    children: [
                      pw.Divider(color: PdfColors.grey100, height: 0.5),
                      pw.Divider(color: PdfColors.grey200, height: 0.5),
                      pw.Divider(color: PdfColors.grey100, height: 0.5),
                    ],
                  ),
                ),
              )),
            ),
          ),
        ],
      ),
    );
  }

  /// Preview and share/print the worksheet
  static Future<void> previewAndPrint({
    required List<TuluCharacter> characters,
    required String title,
  }) async {
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async {
        return generateWorksheet(characters: characters, title: title);
      },
      name: 'TuluLipi_$title',
    );
  }
}
