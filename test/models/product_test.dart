import 'package:flutter_test/flutter_test.dart';
import 'package:inventory/models/product.dart';

void main() {
  group('Product', () {
    test('default constructor uses sensible defaults', () {
      final p = Product();
      expect(p.id, isNull);
      expect(p.itemNr, '');
      expect(p.quantity, 0);
      expect(p.type, 'Pcs');
      expect(p.photoUrl, isNull);
    });

    test('toJson / fromJson round trip preserves fields', () {
      final p = Product(
        itemNr: 'A1',
        itemDescription: 'A table',
        category: 'Inventory 2026',
        quantity: 5,
        type: 'Kg',
        date: '2026-06-24',
        photoUrl: 'https://example.com/x.jpg',
        position: '1.0, 2.0',
        notes: 'some notes',
      );

      final restored = Product.fromJson(p.toJson());

      expect(restored, equals(p));
      expect(restored.hashCode, equals(p.hashCode));
    });

    test('fromJson tolerates missing / null values', () {
      final p = Product.fromJson(<String, dynamic>{});

      expect(p.itemNr, '');
      expect(p.quantity, 0);
      expect(p.type, 'Pcs');
      expect(p.photoUrl, isNull);
    });

    test('getIndex maps column indexes to fields', () {
      final p = Product(
        itemNr: 'A1',
        itemDescription: 'desc',
        quantity: 7,
        type: 'Kg',
        position: 'pos',
        date: '2026-06-24',
      );

      expect(p.getIndex(0), 'A1');
      expect(p.getIndex(1), 'desc');
      expect(p.getIndex(2), '7');
      expect(p.getIndex(3), 'Kg');
      expect(p.getIndex(4), 'pos');
      expect(p.getIndex(5), '2026-06-24');
      expect(p.getIndex(99), '');
    });

    test('equality distinguishes different products', () {
      final a = Product(itemNr: 'A1');
      final b = Product(itemNr: 'B2');
      expect(a == b, isFalse);
    });
  });
}
