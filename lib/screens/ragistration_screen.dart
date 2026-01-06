import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:module3_end/hive/hive.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  Future<void> _registerVendor() async {
    if (_formKey.currentState!.validate()) {
      final vendorBox = Hive.box<Vendor>('vendorBox');
      if (vendorBox.values.any((v) => v.username == _nameController.text)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Username already taken!')),
        );
        return;
      }
      final newVendor = Vendor(
        name: _nameController.text,
        email: _emailController.text,
        phoneNumber: '1234567890',
        username: _nameController.text,
        password: 'password123',
      );
      await vendorBox.add(newVendor);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registration Successful!')),
        );
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vendor Registration')),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: <Widget>[
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter Name' : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter Email' : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'phone number'),
                validator: (value) => value == null || value.isEmpty
                    ? 'Enter Phone number'
                    : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'user name'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter user name' : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'password'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter password' : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'confirm Password',
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Enter confirm Password'
                    : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _registerVendor,
                child: const Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
