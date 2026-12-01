import 'dart:typed_data';
import 'dart:ui' show Offset, Rect;

import 'package:syncfusion_flutter_pdf/pdf.dart';

class PdfEditorPdfOperations {
  const PdfEditorPdfOperations._();

  static PdfEditorTextTarget findTextTargetAt({
    required Uint8List inputBytes,
    required int pageIndex,
    required Offset position,
  }) {
    final pdf = PdfDocument(inputBytes: inputBytes);
    try {
      if (pageIndex < 0 || pageIndex >= pdf.pages.count) {
        throw const FormatException('The selected PDF page does not exist.');
      }
      final page = pdf.pages[pageIndex];
      final size = page.getClientSize();
      final lines = PdfTextExtractor(pdf)
          .extractTextLines(startPageIndex: pageIndex, endPageIndex: pageIndex);
      for (final line in lines) {
        if (line.bounds.width <= 0 ||
            !line.bounds.inflate(8).contains(position)) {
          continue;
        }
        final relativeX = ((position.dx - line.bounds.left) / line.bounds.width)
            .clamp(0.0, 1.0)
            .toDouble();
        return PdfEditorTextTarget(
          text: line.text,
          bounds: line.bounds,
          cursorOffset: (line.text.length * relativeX).round(),
        );
      }
      final width = size.width < 180 ? size.width : 180.0;
      const height = 22.0;
      final left = (position.dx - 8).clamp(0.0, size.width - width).toDouble();
      final top = (position.dy - height / 2)
          .clamp(0.0, size.height - height)
          .toDouble();
      return PdfEditorTextTarget(
        text: '',
        bounds: Rect.fromLTWH(left, top, width, height),
        cursorOffset: 0,
      );
    } finally {
      pdf.dispose();
    }
  }

  static Future<Uint8List> replaceText({
    required Uint8List inputBytes,
    required int pageIndex,
    required Rect bounds,
    required String text,
  }) async {
    final pdf = PdfDocument(inputBytes: inputBytes);
    try {
      if (pageIndex < 0 || pageIndex >= pdf.pages.count) {
        throw const FormatException('The selected PDF page does not exist.');
      }
      if (bounds.width <= 0 || bounds.height <= 0) {
        throw const FormatException('Select a valid text line to edit.');
      }
      final page = pdf.pages[pageIndex];
      final size = page.getClientSize();
      final mask = Rect.fromLTRB(
        (bounds.left - 1).clamp(0.0, size.width).toDouble(),
        (bounds.top - 1).clamp(0.0, size.height).toDouble(),
        (bounds.right + 1).clamp(0.0, size.width).toDouble(),
        (bounds.bottom + 1).clamp(0.0, size.height).toDouble(),
      );
      page.graphics.drawRectangle(
        brush: PdfSolidBrush(PdfColor(255, 255, 255)),
        bounds: mask,
      );
      if (text.trim().isNotEmpty) {
        final fontSize = (bounds.height * .8).clamp(6.0, 24.0).toDouble();
        var font = PdfStandardFont(PdfFontFamily.helvetica, fontSize);
        final measuredWidth = font.measureString(text).width;
        if (measuredWidth > mask.width && measuredWidth > 0) {
          font = PdfStandardFont(
            PdfFontFamily.helvetica,
            (fontSize * mask.width / measuredWidth)
                .clamp(5.0, fontSize)
                .toDouble(),
          );
        }
        page.graphics.drawString(
          text,
          font,
          brush: PdfSolidBrush(PdfColor(20, 45, 60)),
          bounds: mask,
        );
      }
      return Uint8List.fromList(await pdf.save());
    } finally {
      pdf.dispose();
    }
  }

  static Future<Uint8List> addSignature({
    required Uint8List inputBytes,
    required int pageIndex,
    required List<List<Offset>> strokes,
  }) async {
    final pdf = PdfDocument(inputBytes: inputBytes);
    try {
      if (pageIndex < 0 || pageIndex >= pdf.pages.count) {
        throw const FormatException('The selected PDF page does not exist.');
      }
      if (strokes.every((stroke) => stroke.isEmpty)) {
        throw const FormatException('Draw your signature before adding it.');
      }
      final page = pdf.pages[pageIndex];
      final size = page.getClientSize();
      final area = Rect.fromLTWH(
        size.width * .52,
        size.height - 105,
        size.width * .42,
        72,
      );
      final retainedText = PdfTextExtractor(pdf)
          .extractTextLines(startPageIndex: pageIndex, endPageIndex: pageIndex)
          .where((line) => area.overlaps(line.bounds))
          .toList();
      page.graphics.drawRectangle(
        brush: PdfSolidBrush(PdfColor(255, 255, 255)),
        bounds: area,
      );
      for (final line in retainedText) {
        final fontSize = (line.bounds.height * .8).clamp(5.0, 20.0).toDouble();
        page.graphics.drawString(
          line.text,
          PdfStandardFont(PdfFontFamily.helvetica, fontSize),
          brush: PdfSolidBrush(PdfColor(20, 45, 60)),
          bounds: line.bounds,
        );
      }
      final pen = PdfPen(
        PdfColor(20, 45, 60),
        width: 2,
        lineCap: PdfLineCap.round,
      );
      for (final stroke in strokes) {
        for (var index = 1; index < stroke.length; index++) {
          page.graphics.drawLine(
            pen,
            _signaturePoint(stroke[index - 1], area),
            _signaturePoint(stroke[index], area),
          );
        }
        if (stroke.length == 1) {
          final point = _signaturePoint(stroke.single, area);
          page.graphics.drawLine(pen, point, point + const Offset(1, 0));
        }
      }
      return Uint8List.fromList(await pdf.save());
    } finally {
      pdf.dispose();
    }
  }

  static Offset _signaturePoint(Offset point, Rect area) => Offset(
    area.left + point.dx.clamp(0.0, 1.0).toDouble() * area.width,
    area.top + point.dy.clamp(0.0, 1.0).toDouble() * area.height,
  );
}

class PdfEditorTextTarget {
  const PdfEditorTextTarget({
    required this.text,
    required this.bounds,
    required this.cursorOffset,
  });

  final String text;
  final Rect bounds;
  final int cursorOffset;
}
