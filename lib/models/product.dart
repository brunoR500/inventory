import '../index.dart';

class Product {
  String? id;
  String itemNr;
  String itemDescription;
  String category;
  int quantity;
  String type;
  String date;
  String? photoUrl;
  String position;
  String notes;

  Product({
    this.id,
    this.itemNr = '',
    this.itemDescription = '',
    this.category = '',
    this.quantity = 0,
    this.type = "Pcs",
    this.date = '',
    this.photoUrl,
    this.position = '',
    this.notes = '',
  });

  Product.fromJson(Map<String, dynamic> json)
      : id = json['id'] as String?,
        itemNr = json['itemNr'] ?? '',
        itemDescription = json['itemDescription'] ?? '',
        category = json['category'] ?? '',
        quantity = json['quantity'] ?? 0,
        type = json['type'] ?? 'Pcs',
        date = json['date'] ?? '',
        photoUrl = json['photoUrl'] as String?,
        position = json['position'] ?? '',
        notes = json['notes'] ?? '';

  factory Product.fromJsonFactory(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString(),
      itemNr: json['itemNr'] ?? '',
      itemDescription: json['itemDescription'] ?? '',
      category: json['category'] ?? '',
      quantity: int.tryParse('${json['quantity']}') ?? 0,
      type: json['type'] ?? 'Pcs',
      date: json['date'] ?? '',
      photoUrl: json['photoUrl'] as String?,
      position: json['position'] ?? '',
      notes: json['notes'] ?? '',
    );
  }

  Product.fromSnapshot(DocumentSnapshot snapshot)
      : id = snapshot.id,
        itemNr = snapshot.get("itemNr") ?? '',
        itemDescription = snapshot.get("itemDescription") ?? '',
        quantity = snapshot.get("quantity") ?? 0,
        type = snapshot.get('type') ?? 'Pcs',
        category = snapshot.get("category") ?? '',
        date = snapshot.get("date") ?? '',
        photoUrl = snapshot.get("photoUrl") as String?,
        position = snapshot.get('position') ?? '',
        notes = snapshot.get('notes') ?? '';

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['itemNr'] = itemNr;
    data['itemDescription'] = itemDescription;
    data['quantity'] = quantity;
    data['type'] = type;
    data['category'] = category;
    data['date'] = date;
    data['photoUrl'] = photoUrl;
    data['position'] = position;
    data['notes'] = notes;
    return data;
  }

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is Product &&
        other.id == id &&
        other.itemNr == itemNr &&
        other.itemDescription == itemDescription &&
        other.quantity == quantity &&
        other.type == type &&
        other.category == category &&
        other.date == date &&
        other.photoUrl == photoUrl &&
        other.position == position &&
        other.notes == notes;
  }

  @override
  int get hashCode => Object.hash(
        id,
        itemNr,
        itemDescription,
        quantity,
        type,
        category,
        date,
        photoUrl,
        position,
        notes,
      );

  @override
  String toString() {
    return "$id, $itemNr, $itemDescription, $quantity, $type, $category, $date, $photoUrl, $position, $notes";
  }

  String getIndex(int index) {
    switch (index) {
      case 0:
        return itemNr;
      case 1:
        return itemDescription;
      case 2:
        return quantity.toString();
      case 3:
        return type;
      case 4:
        return position;
      case 5:
        return date;
    }
    return '';
  }
}
