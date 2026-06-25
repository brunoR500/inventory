import '../index.dart';

Company company = Company();
final companyProvider = CompanyProvider();
DocPDFProvider docPDFProvider = DocPDFProvider();

/// Initialized in [HomeScreen] before any screen reads from it.
late SharedPreferences prefs;

/// Company logo bytes, loaded on demand. Null until a logo is fetched.
Uint8List? logoCompany;
