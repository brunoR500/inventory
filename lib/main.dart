import 'index.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inventory',
      debugShowCheckedModeBanner: false,
      scrollBehavior: CustomScroll(),
      initialRoute: 'home',
      routes: {
        'home': (BuildContext context) => const HomeScreen(),
        'listProduct': (BuildContext context) => const ListScreen(),
        'product': (BuildContext context) => const ProductScreen(),
        'settings': (BuildContext context) => const SettingsScreen(),
        'verify': (BuildContext context) => const VerifyScreen(),
        'about': (BuildContext context) => const AboutScreen(),
      },
    );
  }
}
