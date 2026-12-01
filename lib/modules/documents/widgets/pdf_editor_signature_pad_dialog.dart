import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class PdfEditorSignaturePadDialog extends StatefulWidget {
  const PdfEditorSignaturePadDialog({super.key});

  @override
  State<PdfEditorSignaturePadDialog> createState() =>
      _PdfEditorSignaturePadDialogState();
}

class _PdfEditorSignaturePadDialogState
    extends State<PdfEditorSignaturePadDialog> {
  final List<List<Offset>> _strokes = [];
  List<Offset> _currentStroke = [];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Draw your signature'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sign with your finger in the box below.',
            style: TextStyle(fontSize: 12, color: AppColors.grey),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: 280,
            height: 170,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = Size(constraints.maxWidth, constraints.maxHeight);
                return GestureDetector(
                  key: const ValueKey('signature-pad'),
                  behavior: HitTestBehavior.opaque,
                  onPanStart: (details) => _startStroke(details, size),
                  onPanUpdate: (details) => _continueStroke(details, size),
                  onPanEnd: (_) => _finishStroke(),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: CustomPaint(
                      size: size,
                      painter: _SignaturePainter(
                        strokes: _strokes
                            .map((stroke) => List<Offset>.from(stroke))
                            .toList(),
                        currentStroke: List<Offset>.from(_currentStroke),
                      ),
                      child: const SizedBox.expand(),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _strokes.isEmpty && _currentStroke.isEmpty
              ? null
              : () => setState(() {
                  _strokes.clear();
                  _currentStroke = [];
                }),
          child: const Text('Clear'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: _strokes.isEmpty
              ? null
              : () => Navigator.pop(
                  context,
                  _strokes.map((stroke) => List<Offset>.from(stroke)).toList(),
                ),
          child: const Text('Add'),
        ),
      ],
    );
  }

  void _startStroke(DragStartDetails details, Size size) {
    setState(() => _currentStroke = [_normalize(details.localPosition, size)]);
  }

  void _continueStroke(DragUpdateDetails details, Size size) {
    setState(
      () => _currentStroke = [
        ..._currentStroke,
        _normalize(details.localPosition, size),
      ],
    );
  }

  void _finishStroke() {
    if (_currentStroke.isEmpty) return;
    setState(() {
      _strokes.add(List<Offset>.from(_currentStroke));
      _currentStroke = [];
    });
  }

  Offset _normalize(Offset point, Size size) => Offset(
    (point.dx / size.width).clamp(0.0, 1.0).toDouble(),
    (point.dy / size.height).clamp(0.0, 1.0).toDouble(),
  );
}

class _SignaturePainter extends CustomPainter {
  const _SignaturePainter({required this.strokes, required this.currentStroke});

  final List<List<Offset>> strokes;
  final List<Offset> currentStroke;

  @override
  void paint(Canvas canvas, Size size) {
    final pen = Paint()
      ..color = AppColors.ink
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    for (final stroke in [...strokes, currentStroke]) {
      if (stroke.isEmpty) continue;
      final path = Path()
        ..moveTo(stroke.first.dx * size.width, stroke.first.dy * size.height);
      for (final point in stroke.skip(1)) {
        path.lineTo(point.dx * size.width, point.dy * size.height);
      }
      canvas.drawPath(path, pen);
    }
  }

  @override
  bool shouldRepaint(_SignaturePainter oldDelegate) =>
      oldDelegate.strokes != strokes ||
      oldDelegate.currentStroke != currentStroke;
}
