import 'package:flutter_test/flutter_test.dart';
import 'package:inventory/models/company.dart';

void main() {
  group('Company', () {
    test('default constructor uses sensible defaults', () {
      final c = Company();
      expect(c.id, isNull);
      expect(c.name, '');
      expect(c.adress, '');
      expect(c.logoUrl, isNull);
    });

    test('toJson / fromJson round trip preserves fields', () {
      final c = Company(
        name: 'Acme',
        adress: 'Main Street 1',
        logoUrl: 'https://example.com/logo.png',
      );

      final restored = Company.fromJson(c.toJson());

      expect(restored.name, c.name);
      expect(restored.adress, c.adress);
      expect(restored.logoUrl, c.logoUrl);
    });

    test('fromJson tolerates missing / null values', () {
      final c = Company.fromJson(<String, dynamic>{});
      expect(c.name, '');
      expect(c.adress, '');
      expect(c.logoUrl, isNull);
    });
  });
}
