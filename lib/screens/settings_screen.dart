import 'dart:developer';
import '../../index.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();

  XFile? _image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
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

  Widget _forms() {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                "Logo company",
                textAlign: TextAlign.left,
              ),
              _viewPhotoSelection(),
              const SizedBox(height: 10.0),
              _nameField(),
              const SizedBox(height: 10.0),
              _adressField(),
              const SizedBox(height: 30.0),
              const Text(
                "Offline settings - Pdf",
                textAlign: TextAlign.left,
              ),
              const Divider(),
              const SizedBox(height: 10.0),
              _changeSta("QrCode"),
              const SizedBox(height: 10.0),
              _changeSta("Titel"),
              const SizedBox(height: 10.0),
              _changeSta("Logo"),
              const SizedBox(height: 10.0),
              _changeSta("Footer"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _changeSta(String titelSet) {
    return SwitchListTile(
      title: Text(titelSet),
      value: prefs.getBool(titelSet) ?? true,
      onChanged: (bool value) {
        setState(() {
          prefs.setBool(titelSet, value);
        });
      },
      secondary: const Icon(Icons.settings),
    );
  }

  Widget _nameField() {
    log(company.name);
    return TextFormField(
      initialValue: company.name,
      decoration: const InputDecoration(
        labelText: 'Name',
      ),
      onSaved: (value) => company.name = value ?? '',
    );
  }

  Widget _adressField() {
    return TextFormField(
      initialValue: company.adress,
      decoration: const InputDecoration(
        labelText: 'Adress',
      ),
      onSaved: (value) => company.adress = value ?? '',
    );
  }

  Widget _viewPhotoSelection() {
    return GestureDetector(
      onTap: () {
        _getPhoto(ImageSource.gallery);
      },
      child: _viewPhoto(),
    );
  }

  Widget _viewPhoto() {
    if (company.logoUrl != null) {
      return FadeInImage(
        image: NetworkImage(company.logoUrl!),
        placeholder: const AssetImage('assets/img/image-placeholder.jpg'),
        height: 300.0,
        width: double.infinity,
        fit: BoxFit.cover,
      );
    }
    final image = _image;
    if (image != null) {
      return kIsWeb
          ? Image.network(image.path)
          : Image.file(
              File(image.path),
              height: 300.0,
              fit: BoxFit.cover,
            );
    }
    return Image.asset(
      'assets/img/image-placeholder.jpg',
      height: 300.0,
      fit: BoxFit.cover,
    );
  }

  void _getPhoto(final ImageSource source) async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
        source: source,
        imageQuality: 50,
        preferredCameraDevice: CameraDevice.front);

    if (pickedFile != null) {
      company.logoUrl = null;
      setState(() {
        _image = pickedFile;
      });
    }
  }

  Future<void> _uploadPhoto() async {
    final image = _image;
    if (image != null) {
      final url = await companyProvider.uploadFile(image);
      if (url != null) {
        company.logoUrl = url;
      }
    }
  }

  void _submit() async {
    final valid = _formKey.currentState!.validate();
    if (!valid) {
      return;
    }

    _formKey.currentState!.save();
    setState(() {});

    await _uploadPhoto();
    if (company.id == null) {
      _saveCompany();
    } else {
      _updateCompany();
    }
  }

  void _saveCompany() async {
    final saved = await companyProvider.addCompany(company: company);
    final message = saved ? 'New settings saved' : 'Error to save the settings';
    _viewAlert(message, saved ? Colors.green : Colors.red);

    _navigateBack(saved);
  }

  void _updateCompany() async {
    final updated = await companyProvider.updateCompany(company: company);
    final message =
        updated ? 'Settings updated' : 'Error to update the settings';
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
}
