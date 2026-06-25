import '../index.dart';

class Company {
  String? id;
  String name;
  String adress;
  String? logoUrl;

  Company({
    this.id,
    this.name = '',
    this.adress = '',
    this.logoUrl,
  });

  Company.fromJson(Map<String, dynamic> json)
      : id = json['id'] as String?,
        name = json['name'] ?? '',
        adress = json['adress'] ?? '',
        logoUrl = json['logoUrl'] as String?;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['adress'] = adress;
    data['logoUrl'] = logoUrl;
    return data;
  }

  Company.fromSnapshot(DocumentSnapshot snapshot)
      : id = snapshot.id,
        name = snapshot.get("name") ?? '',
        adress = snapshot.get("adress") ?? '',
        logoUrl = snapshot.get("logoUrl") as String?;
}
