import 'package:flutter/material.dart';

import '../../data/tapa_repository.dart';
import '../../domain/entities/tapa.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    this.repository = const TapaRepository(),
  });

  final TapaRepository repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تپې')),
      body: FutureBuilder<List<Tapa>>(
        future: repository.loadAll(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Archive could not be opened.'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final tappay = snapshot.data!;
          return ListView.separated(
            padding: const EdgeInsets.all(24),
            itemCount: tappay.length + 1,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              if (index == 0) {
                return Text(
                  'Folk couplets, kept in one place.',
                  style: Theme.of(context).textTheme.bodyLarge,
                );
              }
              final tapa = tappay[index - 1];
              return Card(
                child: ListTile(
                  title: Text(tapa.couplet),
                  subtitle: Text('${tapa.themeLabel} · ${tapa.attribution}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
