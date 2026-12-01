import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tax_app/modules/documents/widgets/pdf_editor_signature_pad_dialog.dart';

void main() {
  testWidgets('returns normalized strokes drawn on the signature pad', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: _SignatureDialogHost()));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final pad = find.byKey(const ValueKey('signature-pad'));
    final bounds = tester.getRect(pad);
    final gesture = await tester.startGesture(
      bounds.topLeft + const Offset(20, 20),
    );
    await gesture.moveTo(bounds.topLeft + const Offset(100, 55));
    await gesture.up();
    await tester.pump();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Strokes: 1'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

class _SignatureDialogHost extends StatefulWidget {
  const _SignatureDialogHost();

  @override
  State<_SignatureDialogHost> createState() => _SignatureDialogHostState();
}

class _SignatureDialogHostState extends State<_SignatureDialogHost> {
  int? _strokeCount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextButton(onPressed: _openDialog, child: const Text('Open')),
          if (_strokeCount != null) Text('Strokes: $_strokeCount'),
        ],
      ),
    );
  }

  Future<void> _openDialog() async {
    final strokes = await showDialog<List<List<Offset>>>(
      context: context,
      builder: (_) => const PdfEditorSignaturePadDialog(),
    );
    if (mounted && strokes != null) {
      setState(() => _strokeCount = strokes.length);
    }
  }
}
