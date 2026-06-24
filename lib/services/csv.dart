import 'dart:convert';
import '../index.dart';

Future<void> createCSVFile(List<Product> data) async {
  List<List<dynamic>> rows = [];
  rows.add([
    "id",
    "item nr.",
    "item description",
    "quantity",
    "type",
    "category",
    "position",
    "date",
    "notes"
  ]);

  for (int i = 0; i < data.length; i++) {
    rows.add([
      data[i].id,
      data[i].itemNr,
      data[i].itemDescription,
      data[i].quantity,
      data[i].type,
      data[i].category,
      data[i].position,
      data[i].date,
      data[i].notes,
    ]);
  }

  final String csv = Csv().encode(rows);

  if (kIsWeb) {
    await downloadCSVWeb(csv);
  } else {
    await downloadCSVMobile(csv);
  }
}

Future<void> downloadCSVWeb(String csv) async {
  final content = base64Encode(utf8.encode(csv));
  final url = 'data:text/csv;base64,$content';
  await launchUrl(Uri.parse(url));
}

Future<void> downloadCSVMobile(String csv) async {
  final dir = await getExternalStorageDirectory();
  if (dir == null) return;
  final file = File('${dir.path}/exported.csv');

  await file.writeAsString(csv);
  await OpenFile.open(file.path);
}
