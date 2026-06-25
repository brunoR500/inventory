import '../index.dart';

class DocPDF {
  String? id;
  String name;
  String category;
  String date;
  String? quantity;
  String companyName;

  DocPDF({
    this.id,
    this.name = '',
    this.category = '',
    this.date = '',
    this.quantity,
    this.companyName = '',
  });

  DocPDF.fromJson(Map<String, dynamic> json)
      : id = json['id'] as String?,
        name = json['name'] ?? '',
        category = json['category'] ?? '',
        date = json['date'] ?? '',
        quantity = json['quantity'] as String?,
        companyName = json['companyName'] ?? '';

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['category'] = category;
    data['date'] = date;
    data['quantity'] = quantity;
    data['companyName'] = companyName;
    return data;
  }

  DocPDF.fromSnapshot(DocumentSnapshot snapshot)
      : id = snapshot.id,
        name = snapshot.get("name") ?? '',
        category = snapshot.get("category") ?? '',
        date = snapshot.get("date") ?? '',
        quantity = snapshot.get("quantity") as String?,
        companyName = snapshot.get("companyName") ?? '';

  @override
  String toString() {
    return "$id, $name, $category, $date, $quantity, $companyName";
  }
}
