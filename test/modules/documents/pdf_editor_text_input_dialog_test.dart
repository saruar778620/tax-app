import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tax_app/modules/documents/widgets/pdf_editor_text_input_dialog.dart';

void main() {
  testWidgets('closes safely while the editor rebuilds', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: _DialogHost()));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Tax note');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Tax note'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('places the cursor where the PDF text was tapped', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: _DialogHost(initialText: 'Taxable income', cursorOffset: 8),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller!.selection.extentOffset, 8);
  });
}

class _DialogHost extends StatefulWidget {
  const _DialogHost({this.initialText = '', this.cursorOffset});

  final String initialText;
  final int? cursorOffset;

  @override
  State<_DialogHost> createState() => _DialogHostState();
}

class _DialogHostState extends State<_DialogHost> {
  String? _result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextButton(onPressed: _openDialog, child: const Text('Open')),
          if (_result != null) Text(_result!),
        ],
      ),
    );
  }

  Future<void> _openDialog() async {
    final result = await showDialog<String>(
      context: context,
      builder: (_) => PdfEditorTextInputDialog(
        title: 'Edit text',
        hint: 'Text',
        initialText: widget.initialText,
        cursorOffset: widget.cursorOffset,
      ),
    );
    if (mounted) setState(() => _result = result);
  }
}
