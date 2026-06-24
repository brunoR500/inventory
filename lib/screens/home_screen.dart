import 'dart:developer';
import '../index.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _productoProvider = ProductProvider();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadItems());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadItems());
  }

  void _loadItems() async {
    List<Company> itemsList = await companyProvider.getCompany();
    log(itemsList.toString());
    if (itemsList.isNotEmpty) {
      company = itemsList[0];
    }
    prefs = await SharedPreferences.getInstance();
    final logoUrl = company.logoUrl;
    if (logoUrl != null) {
      logoCompany = await companyProvider.getLogo(logoUrl);
    }
    if (!mounted) return;
    setState(() {});
  }

//  List<String> lista = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: _actions(),
      ),
      body: SafeArea(
          child: MediaQuery.of(context).size.width < 1000
              ? _productsBuilder(context)
              : Row(children: [
                  const SizedBox(width: 300.0, child: MyDrawer()),
                  SizedBox(
                      width: MediaQuery.of(context).size.width - 300.0,
                      child: _productsBuilder(context))
                ])),
      drawer:
          MediaQuery.of(context).size.width < 1000 ? const MyDrawer() : null,
      floatingActionButton: _addProduct(context),
    );
  }

  List<Widget> _actions() {
    return [
      IconButton(
        icon: Icon(Icons.refresh),
        onPressed: () => setState(() {
          _loadItems();
        }),
      ),
    ];
  }

  Widget _addProduct(BuildContext context) {
    return FloatingActionButton.extended(
      backgroundColor: Theme.of(context).primaryColor,
      icon: Icon(Icons.add),
      label: const Text("Add product"),
      onPressed: () => Navigator.pushNamed(context, 'product')
          .then((value) => setState(() {})),
    );
  }

  Widget _productsBuilder(BuildContext context) {
    return FutureBuilder(
      //Firebase
      future: _productoProvider.getCategories(),
      builder: (BuildContext context, AsyncSnapshot<List<Product>> snapshot) {
        if (snapshot.hasData) {
          return _productsGrid(snapshot.data!);
        } else {
          return _loadingIndicator(context);
        }
      },
    );
  }

  Widget _loadingIndicator(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _productsGrid(final List<Product> products) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: kIsWeb ? 3 : 2,
        //childAspectRatio: MediaQuery.of(context).size.width /
        //    (MediaQuery.of(context).size.height / 2.1),
        mainAxisExtent: 200,
      ),
      itemCount: products.length,
      itemBuilder: (BuildContext contex, i) =>
          _productCard(contex, products[i]),
    );
  }

  Widget _productCard(BuildContext context, final Product product) {
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.all(10.0),
      child: GestureDetector(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: _productImage(product),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 5.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.category,
                    style: TextStyle(fontSize: 17.0),
                    maxLines: 4,
                  ),
                ],
              ),
            )
          ],
        ),
        onTap: () => _onTapProduct(context, product),
      ),
    );
  }

  Widget _productImage(final Product product) {
    if (product.photoUrl == null) {
      return const Image(
        image: AssetImage('assets/img/image-placeholder.jpg'),
        height: 100.0,
        width: double.infinity,
        fit: BoxFit.cover,
      );
    } else {
      return FadeInImage(
        image: NetworkImage(product.photoUrl!),
        placeholder: const AssetImage('assets/img/image-placeholder.jpg'),
        height: 100.0,
        width: double.infinity,
        fit: BoxFit.cover,
      );
    }
  }

  void _onTapProduct(BuildContext context, final Product product) {
    Navigator.pushNamed(context, 'listProduct', arguments: product);
  }
}

class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              UserAccountsDrawerHeader(
                accountName:
                    Text(company.name, style: TextStyle(color: Colors.white)),
                accountEmail:
                    Text(company.adress, style: TextStyle(color: Colors.white)),
                currentAccountPicture: company.logoUrl != null
                    ? ClipOval(
                        child: Container(
                          height: 300,
                          width: 300,
                          color: Colors.grey.shade200,
                          child: FadeInImage(
                            image: NetworkImage(company.logoUrl!),
                            placeholder: const AssetImage(
                                'assets/img/image-placeholder.jpg'),
                            width: 200.0,
                            height: 200.0,
                            fit: BoxFit.contain,
                          ),
                        ),
                      )
                    : null,
                //decoration: BoxDecoration(color: Colors.white),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, 'home', (route) => false);
                },
              ),
              ListTile(
                leading: Icon(Icons.verified),
                title: const Text('Verifiy Document'),
                onTap: () {
                  Navigator.pushNamed(context, 'verify')
                      .then((value) => setState(() {}));
                },
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: const Text('Settings'),
                onTap: () {
                  Navigator.pushNamed(context, 'settings')
                      .then((value) => setState(() {}));
                },
              ),
              ListTile(
                leading: Icon(Icons.info),
                title: const Text('About'),
                onTap: () {
                  Navigator.pushNamed(context, 'about')
                      .then((value) => setState(() {}));
                },
              ),
            ],
          ),
          Column(
            children: [
              Divider(),
              ListTile(
                  title: Text(
                'Version 0.0.1',
                textAlign: TextAlign.center,
              )),
            ],
          )
        ],
      ),
    );
  }
}
