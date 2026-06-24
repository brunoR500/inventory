import 'package:flutter_test/flutter_test.dart';
import 'package:inventory/models/doc_pdf.dart';

void main() {
  group('DocPDF', () {
    test('default constructor uses sensible defaults', () {
      final d = DocPDF();
      expect(d.id, isNull);
      expect(d.name, '');
      expect(d.category, '');
      expect(d.date, '');
      expect(d.quantity, isNull);
      expect(d.companyName, '');
    });

    test('toJson / fromJson round trip preserves fields', () {
      final d = DocPDF(
        name: 'document_2026',
        category: 'Inventory 2026',
        date: '2026-06-24',
        quantity: '42',
        companyName: 'Acme',
      );

      final restored = DocPDF.fromJson(d.toJson());

      expect(restored.name, d.name);
      expect(restored.category, d.category);
      expect(restored.date, d.date);
      expect(restored.quantity, d.quantity);
      expect(restored.companyName, d.companyName);
    });

    test('toString includes the key fields', () {
      final d = DocPDF(name: 'doc', category: 'cat', companyName: 'co');
      expect(d.toString(), contains('doc'));
      expect(d.toString(), contains('cat'));
      expect(d.toString(), contains('co'));
    });
  });
}
