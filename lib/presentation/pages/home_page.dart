import 'package:flutter/material.dart';

import '../../data/tapa_repository.dart';
import '../../domain/entities/tapa.dart';
import 'tapa_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.repository = const TapaRepository(),
  });

  final TapaRepository repository;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const _themes = <String?>[null, 'love', 'war', 'separation'];

  late final Future<List<Tapa>> _load = widget.repository.loadAll();
  String? _theme;

  String _chipLabel(String? theme) {
    return switch (theme) {
      null => 'All',
      'love' => 'مینه',
      'war' => 'جګړه',
      'separation' => 'بېلېدنه',
      _ => theme,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تپې')),
      body: FutureBuilder<List<Tapa>>(
        future: _load,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Archive could not be opened.'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final all = snapshot.data!;
          final tappay = _theme == null
              ? all
              : all.where((tapa) => tapa.theme == _theme).toList();

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Folk couplets, kept in one place.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final theme in _themes)
                    FilterChip(
                      label: Text(_chipLabel(theme)),
                      selected: _theme == theme,
                      onSelected: (_) {
                        setState(() => _theme = theme);
                      },
                    ),
                ],
              ),
              const SizedBox(height: 16),
              if (tappay.isEmpty)
                const Text('No couplets in this theme yet.')
              else
                for (final tapa in tappay) ...[
                  Card(
                    child: ListTile(
                      title: Text(tapa.couplet),
                      subtitle: Text('${tapa.themeLabel} · ${tapa.attribution}'),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) => TapaDetailPage(tapa: tapa),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
            ],
          );
        },
      ),
    );
  }
}
