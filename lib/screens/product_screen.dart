import 'dart:developer';
import '../index.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final _productoProvider = ProductProvider();
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  final _formKey = GlobalKey<FormState>();

  Product _product = Product();
  XFile? _image;

  final List<String> _listProducts = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadItems());
  }

  void _loadItems() async {
    List<Product> itemsList = (await _productoProvider.getCategories());
    for (final element in itemsList) {
      _listProducts.add(element.category.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)?.settings.arguments as Product?;

    if (product != null) {
      _product = product;
    }

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: const Text('Product Add/Update'),
        actions: _actions(),
      ),
      body: _forms(),
    );
  }

  List<Widget> _actions() {
    return [
      IconButton(
        icon: const Icon(Icons.save),
        onPressed: () => _submit(),
      ),
    ];
  }

  Future<void> _showChoiceDialog(BuildContext context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            insetPadding: const EdgeInsets.all(8),
            elevation: 10,
            titlePadding: const EdgeInsets.all(0.0),
            title: Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                  _getCloseButton(context),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 10, 20, 0),
                    child: Column(
                      children: [
                        Text(
                          "Choose option",
                          style: TextStyle(color: Colors.blue),
                        ),
                      ],
                    ),
                  ),
                ])),
            content: SingleChildScrollView(
              child: ListBody(
                children: [
                  const Divider(
                    height: 1,
                    color: Colors.blue,
                  ),
                  ListTile(
                    onTap: () {
                      _getPhoto(ImageSource.gallery);
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    title: const Text("Gallery"),
                    leading: const Icon(
                      Icons.account_box,
                      color: Colors.blue,
                    ),
                  ),
                  const Divider(
                    height: 1,
                    color: Colors.blue,
                  ),
                  ListTile(
                    onTap: () {
                      _getPhoto(ImageSource.camera);
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    title: const Text("Camera"),
                    leading: const Icon(
                      Icons.camera,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  Widget _getCloseButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 10, 10, 0),
      child: Container(
        alignment: FractionalOffset.topRight,
        child: GestureDetector(
          child: const Icon(
            Icons.clear,
            color: Colors.black,
          ),
          onTap: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  Widget _forms() {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(20.0),
        child: Form(
            key: _formKey,
            child: Container(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Column(
                children: <Widget>[
                  _viewPhotoSelection(),
                  const SizedBox(height: 20.0),
                  _nameButton(),
                  const SizedBox(height: 10.0),
                  _itemDescriptionField(),
                  const SizedBox(height: 10.0),
                  _category(),
                  const SizedBox(height: 10.0),
                  _quantityTyp(),
                  const SizedBox(height: 10.0),
                  _positionButton(),
                  const SizedBox(height: 10.0),
                  _notes(),
                  const SizedBox(height: 20.0),
                ],
              ),
            )),
      ),
    );
  }

  Widget _viewPhotoSelection() {
    return GestureDetector(
      onTap: () {
        _showChoiceDialog(context);
      },
      child: _viewPhoto(),
    );
  }

  Widget _viewPhoto() {
    if (_product.photoUrl != null) {
      return FadeInImage(
        image: NetworkImage(_product.photoUrl!),
        placeholder: const AssetImage('assets/img/image-placeholder.jpg'),
        height: kIsWeb ? 400 : 350,
        width: double.infinity,
        fit: BoxFit.scaleDown,
      );
    }
    final image = _image;
    if (image != null) {
      return kIsWeb
          ? Image.network(image.path)
          : Image.file(
              File(image.path),
              height: 300.0,
              fit: BoxFit.scaleDown,
            );
    }
    return Image.asset(
      'assets/img/image-placeholder.jpg',
      height: 300.0,
      fit: BoxFit.scaleDown,
    );
  }

  Widget _itemDescriptionField() {
    return TextFormField(
      key: Key(_product.itemDescription),
      initialValue: _product.itemDescription,
      textCapitalization: TextCapitalization.sentences,
      decoration: const InputDecoration(
        labelText: 'Item Description',
      ),
      onSaved: (value) => _product.itemDescription = value ?? '',
    );
  }

  Widget _category() {
    return TextFormField(
      initialValue: _product.category,
      decoration: const InputDecoration(
        labelText: 'Inventory Name',
      ),
      onSaved: (value) => _product.category = value ?? '',
    );
  }

  Widget _quantityTyp() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
            flex: 3,
            child: TextFormField(
              initialValue: '${_product.quantity}',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Quantity',
              ),
              onSaved: (value) =>
                  _product.quantity = int.tryParse(value ?? '') ?? 0,
            )),
        const SizedBox(
          width: 8,
        ),
        Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: DropdownButtonFormField<String>(
                initialValue: _product.type,
                decoration: const InputDecoration(
                  labelText: "Type",
                ),
                onChanged: (String? newValue) {
                  setState(() {
                    _product.type = newValue ?? _product.type;
                  });
                },
                items: <String>[
                  'Pcs',
                  'Kg',
                  'g',
                  'm',
                  "cm",
                  "mm",
                  "L",
                  "ml",
                  "€"
                ].map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
            ))
      ],
    );
  }

  Widget _positionButton() {
    return Row(
      children: [
        Flexible(
          child: TextFormField(
            key: Key(_product.position),
            initialValue: _product.position,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Position',
            ),
            onSaved: (value) => _product.position = value ?? '',
          ),
        ),
        const SizedBox(
          width: 8,
        ),
        ElevatedButton.icon(
            onPressed: _getPosition,
            icon: const Icon(Icons.gps_fixed),
            label: const Text("GPS")),
      ],
    );
  }

  Widget _notes() {
    return TextFormField(
      key: Key(_product.notes),
      initialValue: _product.notes,
      textCapitalization: TextCapitalization.sentences,
      decoration: const InputDecoration(
        labelText: 'Notes',
      ),
      onSaved: (value) => _product.notes = value ?? '',
    );
  }

  Widget _nameButton() {
    return Row(
      children: [
        Flexible(
          child: TextFormField(
            key: Key(_product.itemNr),
            initialValue: _product.itemNr,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Item Nr.',
            ),
            onSaved: (value) => _product.itemNr = value ?? '',
          ),
        ),
        const SizedBox(
          width: 8,
        ),
        ElevatedButton.icon(
            onPressed: _getBarcode,
            icon: const Icon(Icons.qr_code),
            label: const Text("Barcodescan")),
      ],
    );
  }

  Future<void> _getBarcode() async {
    final code = await scanBarcode(context);
    if (!mounted) return;
    if (code == null) return;
    setState(() {
      _product.itemNr = code;
    });
  }

  Future<void> _getPosition() async {
    final Position position = await determinePosition();
    final String long = position.longitude.toString();
    final String lat = position.latitude.toString();
    if (!mounted) return;
    setState(() {
      log("$long, $lat");
      _product.position = "$long, $lat";
    });
  }

  void _submit() async {
    final valid = _formKey.currentState!.validate();
    if (!valid) {
      return;
    }

    _formKey.currentState!.save();
    setState(() {});
    //Firebase
    await _uploadPhoto();

    _product.date = DateTime.now().toString().split(" ")[0];

    if (_product.id == null) {
      _saveProduct();
    } else {
      _updateProduct();
    }
  }

//Firebase
  void _saveProduct() async {
    final saved = await _productoProvider.addProduct(product: _product);
    final message = saved ? 'New product saved' : 'Error to save the product';
    _viewAlert(message, saved ? Colors.green : Colors.red);

    _navigateBack(saved);
  }

  void _updateProduct() async {
    final updated = await _productoProvider.updateProduct(product: _product);
    final message = updated ? 'Product updated' : 'Error to update the product';
    _viewAlert(message, updated ? Colors.green : Colors.red);
    _navigateBack(updated);
  }

  void _viewAlert(final String message, final Color color) {
    final snackbar = SnackBar(
      backgroundColor: color,
      content: Text(message),
      duration: const Duration(seconds: 2),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }

  void _navigateBack(final bool navigate) {
    if (navigate) {
      Future.delayed(
        const Duration(milliseconds: 1500),
        () {
          if (!mounted) return;
          Navigator.pop(context);
        },
      );
    }
  }

  void _getPhoto(final ImageSource source) async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
        source: source,
        imageQuality: 50,
        preferredCameraDevice: CameraDevice.front);

    if (pickedFile != null) {
      _product.photoUrl = null;
      setState(() {
        _image = pickedFile;
      });
    }
  }

  Future<void> _uploadPhoto() async {
    final image = _image;
    if (image != null) {
      final url = await _productoProvider.uploadFile(image);
      if (url != null) {
        _product.photoUrl = url;
      }
    }
  }
}
