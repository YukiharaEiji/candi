import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpScreen extends StatefulWidget {
  SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}
class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _fullnameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _errorText = '';
  bool _isSignedIn = false;
  bool _obscurePassword = true;

  void _signUp() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String fullName = _fullnameController.text
        .trim(); 
    String username = _usernameController.text
        .trim(); 
    String password = _passwordController.text
        .trim(); 

    if (fullName.isEmpty || username.isEmpty || password.isEmpty) {
      setState(() {
        _errorText = 'Semua field harus diisi!';
      });
      return;
    }
    if (fullName.length < 3) {
      setState(() {
        _errorText = 'Nama lengkap minimal 3 karakter!';
      });
      return;
    }
    if (username.length < 3) {
      setState(() {
        _errorText = 'Username minimal 3 karakter!';
      });
      return;
    }
    String? existingUsername = prefs.getString('username');
    if (existingUsername != null && existingUsername == username) {
      setState(() {
        _errorText = 'Username sudah terdaftar! Gunakan username lain.';
      });
      return;
    }
    if (password.length < 8 ||
        !password.contains(RegExp(r'[A-Z]')) ||
        !password.contains(RegExp(r'[a-z]')) ||
        !password.contains(RegExp(r'[0-9]')) ||
        !password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      setState(() {
        _errorText =
            'Password harus terdiri dari minimal 8 karakter, mengandung huruf  besar, huruf kecil, angka, dan simbol.';
      });
      return;
    }
    setState(() {
      _errorText = '';
    });

    print('*** Sign Up berhasil ***');
    prefs.setString(
      'fullName',
      fullName,
    ); 
    prefs.setString(
      'username',
      username,
    );
    prefs.setString(
      'password',
      password,
    );
    prefs.setBool('isSignedIn', false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sign Up berhasil! Silakan Sign In.'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    Navigator.pushNamed(context, '/signin');
  }

  @override
  void dispose() {
    _fullnameController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text("Sign Up"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: _fullnameController,
                    decoration: InputDecoration(
                      labelText: "Nama Lengkap",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: "Nama Pengguna",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: "Kata Sandi",
                      errorText: _errorText.isNotEmpty ? _errorText : null,
                      border: OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                    obscureText: _obscurePassword,
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      _signUp();
                    },
                    child: const Text("Sign Up"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}