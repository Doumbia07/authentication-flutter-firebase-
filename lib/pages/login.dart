import 'package:ecommerce/services/firebase/auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});
  final String title;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordConfirmController = TextEditingController();
  bool _isloading = false;
  bool _forLogin = true;

  @override
  //SERT A NETOYRER LES CHAMPS
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordConfirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(_forLogin ? widget.title : "S'inscrire"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              //GMAIL
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  label: Text("Email"),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the email';
                  } else {
                    return null;
                  }
                },
              ),

              // Mot de passe (toujours affiché)
              SizedBox(height: 20),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  label: Text("Password"),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the password';
                  }
                  return null;
                },
              ),

              // Confirmation du mot de passe (uniquement en inscription)
              SizedBox(height: 20),
              if (!_forLogin)
                TextFormField(
                  controller: _passwordConfirmController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.lock),
                    label: Text("Confirm Password"),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password confirmation required';
                    } else if (value != _passwordController.text) {
                      return 'Les mots de passe ne correspondent pas';
                    }
                    return null;
                  },
                ),
              SizedBox(height: 20),
              Container(
                color: const Color.fromARGB(255, 200, 171, 248),
                width: double.infinity,
                margin: const EdgeInsets.only(top: 30),
                child: ElevatedButton(
                  onPressed: _isloading
                      ? null
                      : () async {
                          if (_formKey.currentState!.validate()) {
                            //Login
                            if (mounted) {
                              setState(() {
                                _isloading = true;
                              });
                            }
                            try {
                              if (_forLogin) {
                                await Auth().loginwithEmailAndPassword(
                                  _emailController.text,
                                  _passwordController.text,
                                );
                              } else {
                                await Auth().createUserWithEmailAndPassword(
                                  _emailController.text,
                                  _passwordController.text,
                                );
                              }

                              if (mounted) {
                                setState(() {
                                  _isloading = false;
                                });
                              }
                            } on FirebaseAuthException catch (e) {
                              if (mounted) {
                                setState(() {
                                  _isloading = false;
                                });
                              }
                              //message erro
                              // ignore: use_build_context_synchronously
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("${e.message}"),
                                  behavior: SnackBarBehavior.floating,
                                  backgroundColor: Colors.red,
                                  showCloseIcon: true,
                                ),
                              );
                            }
                          }
                        },
                  child: _isloading
                      ? CircularProgressIndicator()
                      : Text(_forLogin ? "Se connecter" : "S'inscrire"),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                child: TextButton(
                  onPressed: () {
                    /* 
                    _emailController.text = "";
                    _passwordController.text = "";
                    _passwordConfirmController.text = ""; */

                    setState(() {
                      _forLogin = !_forLogin;
                    });
                  },
                  child: Text(
                    _forLogin
                        ? "je n'es pas un compte, S'inscrire"
                        : "J'ai deja un compte, Se Connecter",
                  ),
                ),
              ),
              const Divider(),
              ElevatedButton.icon(
                icon: Image.asset("assets/images/google.png", height: 30),
                onPressed: () {
                  Auth().signInWithGoogle();
                },
                label: Text("Contibuer with Google"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
