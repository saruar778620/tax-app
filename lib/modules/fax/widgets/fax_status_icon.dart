import 'package:flutter/material.dart';

import '../models/fax_models.dart';

class FaxStatusIcon extends StatelessWidget {
  const FaxStatusIcon({super.key, required this.status});

  final FaxStatus status;

  @override
  Widget build(BuildContext context) {
    final style = _styleFor(status);
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: style.background,
        shape: BoxShape.circle,
      ),
      child: Icon(
        style.icon,
        size: 17,
        color: style.foreground,
      ),
    );
  }

  _FaxStatusStyle _styleFor(FaxStatus value) {
    return switch (value) {
      FaxStatus.delivered => const _FaxStatusStyle(
          icon: Icons.check,
          background: Color(0xFF10B981),
          foreground: Colors.white,
        ),
      FaxStatus.sending => const _FaxStatusStyle(
          icon: Icons.send_rounded,
          background: Color(0xFFDBEAFE),
          foreground: Color(0xFF111827),
        ),
      FaxStatus.failed => const _FaxStatusStyle(
          icon: Icons.close,
          background: Color(0xFFF43F5E),
          foreground: Colors.white,
        ),
    };
  }
}

class _FaxStatusStyle {
  const _FaxStatusStyle({
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
}
