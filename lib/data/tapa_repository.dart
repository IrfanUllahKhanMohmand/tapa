import 'dart:convert';

import 'package:flutter/services.dart';

import '../domain/entities/tapa.dart';

class TapaRepository {
  const TapaRepository();

  Future<List<Tapa>> loadAll() async {
    final raw = await rootBundle.loadString('assets/data/tappay.json');
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => Tapa.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
