import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapa/domain/entities/tapa.dart';
import 'package:tapa/main.dart';
import 'package:tapa/presentation/pages/home_page.dart';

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
    await tester.pumpWidget(const TapaApp());
    await tester.pumpAndSettle();

    expect(find.text('تپې'), findsOneWidget);
    expect(find.textContaining('ستا نوم په زړه کې مې پټ دی'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(HomePage))),
      TextDirection.rtl,
    );
  });
}
