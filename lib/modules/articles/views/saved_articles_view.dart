import 'package:flutter/material.dart';

import 'articles_view.dart';

class SavedArticlesView extends StatelessWidget {
  const SavedArticlesView({super.key});

  @override
  Widget build(BuildContext context) {
    return const ArticlesView(savedOnly: true);
  }
}
