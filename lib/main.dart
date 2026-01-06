import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:module3_end/cart/cart_item.dart';
import 'package:module3_end/hive/hive.dart';
import 'package:module3_end/screens/ragistration_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';


const String _isLoggedInKey = 'isLoggedIn';
const String _vendorBoxName = 'vendorBox';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(VendorAdapter());
  await Hive.openBox<Vendor>(_vendorBoxName);
  final prefs = await SharedPreferences.getInstance();
  final bool isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: VendorApp(isLoggedIn: isLoggedIn),
    ),
  );
}
class VendorApp extends StatelessWidget {
  final bool isLoggedIn;
  const VendorApp({super.key, required this.isLoggedIn});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vendor App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: isLoggedIn ? const RegistrationScreen() : const LoginScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/login': (context) => const LoginScreen(),
      },
    );
  }
}
Future<void> setLoggedIn(bool value) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(_isLoggedInKey, value);
}
