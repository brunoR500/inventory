import 'dart:developer';
import '../index.dart';

class VerifyScreen extends StatefulWidget {
  const VerifyScreen({super.key});

  @override
  State<VerifyScreen> createState() => _VerifyScreenState();
}

class _VerifyScreenState extends State<VerifyScreen> {
  String scannedItem = "";
  DocPDF? resultSearch;
  final myController = TextEditingController();
  String status = "";
  Color? texts;
  List<DocPDF> pdfs = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadItems());
  }

  void _loadItems() async {
    pdfs = (await docPDFProvider.getPDFs());
    log(pdfs.length.toString());
    if (pdfs.isNotEmpty) {
      log(pdfs[0].toString());
    }
  }

  @override
  void dispose() {
    myController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Verify Document'),
      ),
      body: Container(
        margin: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _searchField(),
            const SizedBox(height: 10.0),
            _cardResult()
          ],
        ),
      ),
      floatingActionButton: kIsWeb ? null : _addProduct(context),
    );
  }

  Widget _searchField() {
    return TextFormField(
      cursorColor: Theme.of(context).colorScheme.primary,
      maxLength: 20,
      controller: myController,
      decoration: InputDecoration(
        icon: const Icon(Icons.qr_code),
        labelText: 'Label text',
        labelStyle: const TextStyle(
          color: Color(0xFF6200EE),
        ),
        helperText: 'Insert the content of the QR code',
        suffixIcon: IconButton(
          onPressed: () {
            _getBarcodeText(myController.text);
          },
          icon: const Icon(Icons.search),
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF6200EE)),
        ),
      ),
    );
  }

  Color? _getColor(String status) {
    switch (status) {
      case "Ok":
        texts = Colors.white;
        return Colors.green;
      case "Not found":
        texts = Colors.white;
        return Colors.red;
      default:
        texts = Colors.black;
        return null;
    }
  }

  Widget _cardResult() {
    return Card(
      color: _getColor(status),
      child: Padding(
        padding: const EdgeInsets.only(
            top: 10.0, left: 6.0, right: 6.0, bottom: 30.0),
        child: ExpansionTile(
          title: Text(
            "Status : $status",
            style: TextStyle(color: texts),
          ),
          children: <Widget>[
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 14.0,
                  color: texts,
                ),
                children: <TextSpan>[
                  const TextSpan(
                      text: '\nScanned QrCode : ',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(
                    text: scannedItem,
                  ),
                  const TextSpan(
                      text: '\nName : ',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(
                    text: resultSearch?.name ?? '',
                  ),
                  const TextSpan(
                      text: '\nInventory name : ',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(
                    text: resultSearch?.category ?? '',
                  ),
                  const TextSpan(
                      text: '\nCompany : ',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(
                    text: resultSearch?.companyName ?? '',
                  ),
                  const TextSpan(
                      text: '\nDate : ',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(
                    text: resultSearch?.date ?? '',
                  ),
                  const TextSpan(
                      text: '\nQuantity : ',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(
                    text: resultSearch?.quantity ?? '',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8.0),
          ],
        ),
      ),
    );
  }

  Widget _addProduct(BuildContext context) {
    return FloatingActionButton.extended(
      backgroundColor: Theme.of(context).primaryColor,
      icon: const Icon(Icons.qr_code),
      label: const Text("Scan QrCode"),
      onPressed: () => _getBarcode(),
    );
  }

  Future<void> _getBarcode() async {
    final code = await scanBarcode(context);
    if (!mounted) return;
    setState(() {
      scannedItem = code ?? '';
      resultSearch = _search(scannedItem);
      status = (resultSearch != null) ? "Ok" : "Not found";
    });
  }

  DocPDF? _search(String toSearch) {
    for (final element in pdfs) {
      if (element.id == toSearch) {
        return element;
      }
    }
    return null;
  }

  void _getBarcodeText(String value) {
    scannedItem = value;
    setState(() {
      resultSearch = _search(scannedItem);
      status = (resultSearch != null) ? "Ok" : "Not found";
    });
  }
}
