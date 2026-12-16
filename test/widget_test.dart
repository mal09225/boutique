import 'dart:io' show HttpException;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:boutique/main.dart';
import 'package:boutique/models/product.dart';
import 'package:boutique/services/product_api.dart';

void main() {
  test('Product.fromJson gere int, double et rating absent', () {
    final p1 = Product.fromJson({
      'id': 1,
      'title': 'Sac',
      'price': 695,
      'category': 'bags',
      'image': 'https://example.com/img.png',
    });
    expect(p1.price, 695.0);
    expect(p1.rate, 0.0);

    final p2 = Product.fromJson({
      'id': 2,
      'title': 'Veste',
      'price': 109.95,
      'category': 'clothing',
      'image': 'https://example.com/img2.png',
      'rating': {'rate': 4.5, 'count': 10},
    });
    expect(p2.price, 109.95);
    expect(p2.rate, 4.5);
  });

  test('ProductApi.fetchAll parse le JSON et gere les erreurs HTTP', () async {
    final apiOk = ProductApi(
      client: MockClient((_) async => http.Response(
            '[{"id":1,"title":"Sac","price":35,"category":"bags","image":"","rating":{"rate":4.5,"count":10}}]',
            200,
          )),
    );
    final produits = await apiOk.fetchAll();
    expect(produits.length, 1);
    expect(produits.single.price, 35.0);

    final apiErr = ProductApi(
      client: MockClient((_) async => http.Response('', 500)),
    );
    expect(apiErr.fetchAll(), throwsA(isA<HttpException>()));
  });

  testWidgets('BoutiqueApp affiche le titre Boutique', (tester) async {
    await tester.pumpWidget(const BoutiqueApp());
    expect(find.text('Boutique'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
