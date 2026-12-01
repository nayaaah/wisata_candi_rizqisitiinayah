import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  //todo 1 : inisiasi state
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _errorText = '';
  bool _obscurePassword = true;
  bool _isSignedIn = false;

  //todo 2 : membuat method _signIn
void _signIn() async{
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final String savedUsername = prefs.getString('username') ?? '';
  final String savedPassword = prefs.getString('password') ?? '';
  final String enteredUsername = _usernameController.text.trim();
  final String enteredPassword = _passwordController.text.trim();

}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign in"),
        ),
        body: Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                  SizedBox(height: 16),
                  //field Username
                  TextFormField(
                  controller: _usernameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Nama Pengguna',
                    border: OutlineInputBorder()
                  ),
                  ),

                  //field Password
                  TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: 'Kata Sandi',
                    errorText: _errorText.isNotEmpty ? _errorText : null,
                    border: OutlineInputBorder(),
                    suffixIcon: IconButton( //untuk menambah icon mata
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword; //untuk mengubah nilai _obscurePassword menjadi kebalikan dari nilai sebelumnya
                        });
                      },
                      icon: Icon(
                        _obscurePassword
                        ? Icons.visibility
                        : Icons.visibility_off,
                      )
                    )
                  ),
                  obscureText: _obscurePassword, // Menyembunyikan teks password
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _signIn,
                    child: Text('Sign In')),
                    SizedBox(height: 10),
                    RichText(
                      text: TextSpan(
                        text: 'Don\'t have an account? ',
                        style: TextStyle(color: Colors.black),
                        children: [
                          TextSpan(
                            text: "Belum punya akun?",
                            style: TextStyle(fontSize: 16, color: Colors.blueAccent),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "Daftar di sini",
                            style: TextStyle(fontSize: 16, color: Colors.blue,
                            decoration: TextDecoration.underline),
                            
                            recognizer: TapGestureRecognizer()..onTap = () {
                              Navigator.pushNamed(context, 'signup');
                            }
                          )
                        ]
                      ),
                        ],
              ),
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