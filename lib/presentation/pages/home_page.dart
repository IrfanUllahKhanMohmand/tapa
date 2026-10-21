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
  String _query = '';
  var _favoritesOnly = false;
  final Set<String> _favorites = {};

  String _chipLabel(String? theme) {
    return switch (theme) {
      null => 'All',
      'love' => 'مینه',
      'war' => 'جګړه',
      'separation' => 'بېلېدنه',
      _ => theme,
    };
  }

  List<Tapa> _visible(List<Tapa> all) {
    final q = _query.trim().toLowerCase();
    return all.where((tapa) {
      if (_theme != null && tapa.theme != _theme) {
        return false;
      }
      if (_favoritesOnly && !_favorites.contains(tapa.id)) {
        return false;
      }
      if (q.isEmpty) {
        return true;
      }
      return tapa.lineOne.toLowerCase().contains(q) ||
          tapa.lineTwo.toLowerCase().contains(q) ||
          tapa.attribution.toLowerCase().contains(q) ||
          tapa.themeLabel.toLowerCase().contains(q);
    }).toList();
  }

  Future<void> _openDetail(Tapa tapa) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (context) => TapaDetailPage(
          tapa: tapa,
          favorited: _favorites.contains(tapa.id),
          onFavoriteChanged: (value) {
            setState(() {
              if (value) {
                _favorites.add(tapa.id);
              } else {
                _favorites.remove(tapa.id);
              }
            });
          },
        ),
      ),
    );
    if (mounted) {
      setState(() {});
    }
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

          final tappay = _visible(snapshot.data!);

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Folk couplets, kept in one place.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Search',
                  hintText: 'Couplet, theme, or source',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => setState(() => _query = value),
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
                  FilterChip(
                    label: const Text('Favourites'),
                    selected: _favoritesOnly,
                    onSelected: (_) {
                      setState(() => _favoritesOnly = !_favoritesOnly);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (tappay.isEmpty)
                const Text('No couplets match that filter.')
              else
                for (final tapa in tappay) ...[
                  Card(
                    child: ListTile(
                      title: Text(tapa.couplet),
                      subtitle: Text('${tapa.themeLabel} · ${tapa.attribution}'),
                      trailing: Icon(
                        _favorites.contains(tapa.id)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        size: 20,
                      ),
                      onTap: () => _openDetail(tapa),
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
