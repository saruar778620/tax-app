import 'package:flutter/material.dart';

class PdfEditorTextInputDialog extends StatefulWidget {
  const PdfEditorTextInputDialog({
    super.key,
    required this.title,
    required this.hint,
    this.initialText = '',
    this.cursorOffset,
  });

  final String title;
  final String hint;
  final String initialText;
  final int? cursorOffset;

  @override
  State<PdfEditorTextInputDialog> createState() =>
      _PdfEditorTextInputDialogState();
}

class _PdfEditorTextInputDialogState extends State<PdfEditorTextInputDialog> {
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.initialText);
    final offset = (widget.cursorOffset ?? widget.initialText.length).clamp(
      0,
      widget.initialText.length,
    );
    _textController.selection = TextSelection.collapsed(offset: offset);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _textController,
        autofocus: true,
        textInputAction: TextInputAction.done,
        decoration: InputDecoration(hintText: widget.hint),
        onSubmitted: (_) => _submit(context),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(onPressed: () => _submit(context), child: const Text('Add')),
      ],
    );
  }

  void _submit(BuildContext context) {
    Navigator.pop(context, _textController.text.trim());
  }
}
