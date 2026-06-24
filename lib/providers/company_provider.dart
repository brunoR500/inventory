import 'dart:developer';
import '../index.dart';

class CompanyProvider {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  bool _status = false;

  Future<bool> addCompany({required final Company company}) async {
    try {
      await _db
          .collection("company")
          .doc(company.id)
          .set(company.toJson())
          .whenComplete(() => _status = true);
      return _status;
    } catch (e) {
      log('addCompany error: $e');
      return _status;
    }
  }

  Future<bool> updateCompany({required final Company company}) async {
    try {
      await _db
          .collection("company")
          .doc(company.id)
          .update(company.toJson())
          .whenComplete(() => _status = true);
      return _status;
    } catch (e) {
      log('updateCompany error: $e');
      return _status;
    }
  }

  Future<List<Company>> getCompany() async {
    QuerySnapshot snapshot = await _db.collection("company").get();
    List<Company> listCompanies = snapshot.docs.map((DocumentSnapshot doc) {
      return Company.fromSnapshot(doc);
    }).toList();
    return listCompanies;
  }

  Future<String?> uploadFile(final XFile image) async {
    final String filename = image.path.split("/").last;
    try {
      await _storage.ref(filename).putData(await image.readAsBytes());
      return await _storage.ref(filename).getDownloadURL();
    } on FirebaseException catch (error) {
      log('uploadFile error: $error');
      return null;
    }
  }

  Future<Uint8List> getLogo(String url) {
    return InternetFile.get(url);
  }
}
