import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:module3_end/hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
const String _isLoggedInKey = 'isLoggedIn';
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _usernameController = TextEditingController();
  Vendor? _currentVendor;
  bool _isEditing = false;
  final _vendorBox = Hive.box<Vendor>('vendorBox');
  @override
  void initState() {
    super.initState();
    _loadVendorData();
  }
  void _loadVendorData() {
    if (_vendorBox.isNotEmpty) {
      _currentVendor = _vendorBox.values.first;
      _nameController.text = _currentVendor!.name;
      _emailController.text = _currentVendor!.email;
      _phoneController.text = _currentVendor!.phoneNumber;
      _usernameController.text = _currentVendor!.username;
    }
  }
  Future<void> _updateVendorData() async {
    if (_currentVendor != null) {
      _currentVendor!.name = _nameController.text;
      _currentVendor!.email = _emailController.text;
      _currentVendor!.phoneNumber = _phoneController.text;
      await _currentVendor!.save();
      setState(() {
        _isEditing = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile Updated Successfully!')),
        );
      }
    }
  }
  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, false);

    if (mounted) {
      Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
    }
  }
  @override
  Widget build(BuildContext context) {
    if (_currentVendor == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: const Center(child: Text('Vendor data not found.')),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Profile'),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.save : Icons.edit),
            onPressed: () {
              if (_isEditing) {
                _updateVendorData();
              } else {
                setState(() {
                  _isEditing = true;
                });
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name'),
              enabled: _isEditing,
            ),
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
              enabled: _isEditing,
            ),
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(labelText: 'Phone Number'),
              enabled: _isEditing,
            ),
            TextFormField(
              controller: _usernameController,
              decoration: const InputDecoration(
                labelText: 'Username (Read-only)',
              ),
              enabled: false,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _logout,
              child: const Text('Logout', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }
}
