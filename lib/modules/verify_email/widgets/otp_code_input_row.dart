import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'otp_digit_box.dart';

class OtpCodeInputRow extends StatefulWidget {
  const OtpCodeInputRow({
    super.key,
    required this.onCodeChanged,
    this.length = 6,
  });

  final ValueChanged<String> onCodeChanged;
  final int length;

  @override
  State<OtpCodeInputRow> createState() => _OtpCodeInputRowState();
}

class _OtpCodeInputRowState extends State<OtpCodeInputRow> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(
      widget.length,
      (index) => FocusNode(
        onKeyEvent: (_, event) => _handleKeyEvent(index, event),
      ),
    );
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  KeyEventResult _handleKeyEvent(int index, KeyEvent event) {
    final isBackspace =
        event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.backspace;
    if (isBackspace && _controllers[index].text.isEmpty && index > 0) {
      _controllers[index - 1].clear();
      _focusNodes[index - 1].requestFocus();
      _notifyCodeChanged();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _onDigitChanged(int index, String value) {
    if (value.length > 1) {
      _applyPastedCode(index, value);
      return;
    }

    if (value.isNotEmpty && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    _notifyCodeChanged();
  }

  void _applyPastedCode(int startIndex, String pasted) {
    final digits = pasted.replaceAll(RegExp(r'\D'), '');
    for (var i = 0; i < digits.length && startIndex + i < widget.length; i++) {
      _controllers[startIndex + i].text = digits[i];
    }
    final nextIndex = (startIndex + digits.length).clamp(0, widget.length - 1);
    _focusNodes[nextIndex].requestFocus();
    _notifyCodeChanged();
  }

  void _notifyCodeChanged() {
    final code = _controllers.map((c) => c.text).join();
    widget.onCodeChanged(code);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(widget.length, (index) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == widget.length - 1 ? 0 : 8),
            child: OtpDigitBox(
              controller: _controllers[index],
              focusNode: _focusNodes[index],
              textInputAction: index == widget.length - 1
                  ? TextInputAction.done
                  : TextInputAction.next,
              onChanged: (value) => _onDigitChanged(index, value),
            ),
          ),
        );
      }),
    );
  }
}
