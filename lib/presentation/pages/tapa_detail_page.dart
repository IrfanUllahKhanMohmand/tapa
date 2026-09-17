import 'package:flutter/material.dart';

import '../../domain/entities/tapa.dart';

class TapaDetailPage extends StatelessWidget {
  const TapaDetailPage({super.key, required this.tapa});

  final Tapa tapa;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(tapa.themeLabel)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(tapa.lineOne, style: textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(tapa.lineTwo, style: textTheme.headlineSmall),
          const SizedBox(height: 24),
          Text('Theme', style: textTheme.titleSmall),
          const SizedBox(height: 8),
          Text(tapa.themeLabel),
          const SizedBox(height: 24),
          Text('Source', style: textTheme.titleSmall),
          const SizedBox(height: 8),
          Text(tapa.attribution),
        ],
      ),
    );
  }
}
