import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../widgets/documents_tab_body.dart';

class DocumentsView extends StatelessWidget {
  const DocumentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
          ),
          const DocumentsTabBody(),
        ],
      ),
    );
  }
}
