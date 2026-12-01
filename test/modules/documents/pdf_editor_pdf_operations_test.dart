import 'dart:typed_data';
import 'dart:ui' show Offset, Rect;

import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:tax_app/modules/documents/mixins/pdf_editor_pdf_operations.dart';

void main() {
  test('finds tapped text and supports replacement and signing', () async {
    final source = PdfDocument();
    source.pages.add().graphics.drawString(
      'Original line',
      PdfStandardFont(PdfFontFamily.helvetica, 12),
      bounds: Rect.fromLTWH(48, 48, 140, 20),
    );
    final sourceBytes = Uint8List.fromList(await source.save());
    source.dispose();
    final parsed = PdfDocument(inputBytes: sourceBytes);
    final selectedBounds = PdfTextExtractor(parsed)
        .extractTextLines(startPageIndex: 0, endPageIndex: 0)
        .single
        .bounds;
    parsed.dispose();
    final textTarget = PdfEditorPdfOperations.findTextTargetAt(
      inputBytes: sourceBytes,
      pageIndex: 0,
      position: selectedBounds.center,
    );
    expect(textTarget.text, 'Original line');
    final insertionTarget = PdfEditorPdfOperations.findTextTargetAt(
      inputBytes: sourceBytes,
      pageIndex: 0,
      position: const Offset(300, 300),
    );
    expect(insertionTarget.text, isEmpty);

    final withReplacement = await PdfEditorPdfOperations.replaceText(
      inputBytes: sourceBytes,
      pageIndex: 0,
      bounds: selectedBounds,
      text: 'Updated line',
    );
    final firstSignature = await PdfEditorPdfOperations.addSignature(
      inputBytes: withReplacement,
      pageIndex: 0,
      strokes: [
        [const Offset(.1, .2), const Offset(.4, .6), const Offset(.8, .3)],
      ],
    );
    final withReplacementSignature = await PdfEditorPdfOperations.addSignature(
      inputBytes: firstSignature,
      pageIndex: 0,
      strokes: [
        [const Offset(.2, .4), const Offset(.5, .2), const Offset(.7, .8)],
      ],
    );
    final result = PdfDocument(inputBytes: withReplacementSignature);
    final extractedText = PdfTextExtractor(result).extractText();

    expect(result.pages.count, 1);
    expect(extractedText, contains('Updated line'));
    result.dispose();
  });

  test('rejects a page index outside the PDF', () async {
    final source = PdfDocument();
    source.pages.add();
    final sourceBytes = Uint8List.fromList(await source.save());
    source.dispose();

    await expectLater(
      PdfEditorPdfOperations.replaceText(
        inputBytes: sourceBytes,
        pageIndex: 1,
        bounds: Rect.fromLTWH(10, 10, 40, 20),
        text: 'Invalid page',
      ),
      throwsA(isA<FormatException>()),
    );
  });
}
