import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapa/data/tapa_repository.dart';
import 'package:tapa/domain/entities/tapa.dart';
import 'package:tapa/presentation/pages/home_page.dart';
import 'package:tapa/presentation/pages/tapa_detail_page.dart';

class _SeedRepository implements TapaRepository {
  @override
  Future<List<Tapa>> loadAll() async {
    return const [
      Tapa(
        id: 'love-1',
        lineOne: 'ستا نوم په زړه کې مې پټ دی',
        lineTwo: 'له لرې نه هم راته څرګندېږې',
        theme: 'love',
        attribution: 'Oral tradition',
      ),
      Tapa(
        id: 'war-1',
        lineOne: 'د غره باد په توره کې دی',
        lineTwo: 'مور ته د زوی سلام وړه',
        theme: 'war',
        attribution: 'Oral tradition',
      ),
    ];
  }
}

void main() {
  test('parses a tapa and maps the theme', () {
    final tapa = Tapa.fromJson({
      'id': 'love-1',
      'lineOne': 'a',
      'lineTwo': 'b',
      'theme': 'love',
      'attribution': 'Oral tradition',
    });
    expect(tapa.themeLabel, 'مینه');
    expect(tapa.couplet, 'a\nb');
  });

  testWidgets('lists seed tappay in RTL', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        ),
        home: HomePage(repository: _SeedRepository()),
      ),
    );
    await tester.pump();

    expect(find.text('تپې'), findsOneWidget);
    expect(find.textContaining('ستا نوم په زړه کې مې پټ دی'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(HomePage))),
      TextDirection.rtl,
    );
  });

  testWidgets('filters by theme and opens detail', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        ),
        home: HomePage(repository: _SeedRepository()),
      ),
    );
    await tester.pump();

    await tester.tap(find.widgetWithText(FilterChip, 'جګړه'));
    await tester.pump();

    expect(find.textContaining('ستا نوم په زړه کې مې پټ دی'), findsNothing);
    expect(find.textContaining('د غره باد په توره کې دی'), findsOneWidget);

    await tester.tap(find.textContaining('د غره باد په توره کې دی'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(TapaDetailPage), findsOneWidget);
    expect(find.text('جګړه'), findsWidgets);
    expect(find.text('Oral tradition'), findsOneWidget);
  });

  testWidgets('searches and favourites a couplet', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        ),
        home: HomePage(repository: _SeedRepository()),
      ),
    );
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'توره');
    await tester.pump();
    expect(find.textContaining('د غره باد په توره کې دی'), findsOneWidget);
    expect(find.textContaining('ستا نوم په زړه کې مې پټ دی'), findsNothing);

    await tester.tap(find.textContaining('د غره باد په توره کې دی'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(TapaDetailPage), findsOneWidget);
    await tester.tap(find.byTooltip('Save favourite'));
    await tester.pump();
    expect(find.byTooltip('Remove favourite'), findsOneWidget);
  });
}
