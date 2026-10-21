import 'package:flutter/material.dart';

import '../../domain/entities/tapa.dart';

class TapaDetailPage extends StatefulWidget {
  const TapaDetailPage({
    super.key,
    required this.tapa,
    required this.favorited,
    required this.onFavoriteChanged,
  });

  final Tapa tapa;
  final bool favorited;
  final ValueChanged<bool> onFavoriteChanged;

  @override
  State<TapaDetailPage> createState() => _TapaDetailPageState();
}

class _TapaDetailPageState extends State<TapaDetailPage> {
  late bool _favorited = widget.favorited;

  void _toggle() {
    final next = !_favorited;
    setState(() => _favorited = next);
    widget.onFavoriteChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.tapa.themeLabel),
        actions: [
          IconButton(
            tooltip: _favorited ? 'Remove favourite' : 'Save favourite',
            onPressed: _toggle,
            icon: Icon(_favorited ? Icons.favorite : Icons.favorite_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(widget.tapa.lineOne, style: textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(widget.tapa.lineTwo, style: textTheme.headlineSmall),
          const SizedBox(height: 24),
          Text('Theme', style: textTheme.titleSmall),
          const SizedBox(height: 8),
          Text(widget.tapa.themeLabel),
          const SizedBox(height: 24),
          Text('Source', style: textTheme.titleSmall),
          const SizedBox(height: 8),
          Text(widget.tapa.attribution),
        ],
      ),
    );
  }
}
