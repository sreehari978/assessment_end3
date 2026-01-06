import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:module3_end/hive/hive.dart';
import 'package:module3_end/screens/ragistration_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
const String _isLoggedInKey = 'isLoggedIn';
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  Future<void> _setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, value);
  }
  void _login(BuildContext context, String username, String password) {
    final vendorBox = Hive.box<Vendor>('vendorBox');
    final vendor = vendorBox.values.firstWhere(
      (v) => v.username == username && v.password == password,
      orElse: () => throw Exception('Invalid Credentials'),
    );
    if (vendor.username == username) {
      _setLoggedIn(true);
      if (context.mounted) {
        Navigator.of(context).pushReplacementNamed('/home');
      }
    } else {
       if (context.mounted) {
         ScaffoldMessenger.of(context).showSnackBar(
           const SnackBar(content: Text('Invalid Username or Password')),
         );
       }
    }
  }
  @override
  Widget build(BuildContext context) {
    final usernameController = TextEditingController(text: '');
    final passwordController = TextEditingController(text: '');
    return Scaffold(
      appBar: AppBar(title: const Text('Vendor Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextFormField(controller: usernameController, decoration: const InputDecoration(labelText: 'Username')),
            TextFormField(controller: passwordController, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _login(context, usernameController.text, passwordController.text),
              child: const Text('Login'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegistrationScreen()));
              },
              child: const Text('Register Here'),
            ),
          ],
        ),
      ),
    );
  }
}



