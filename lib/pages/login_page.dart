import 'package:flutter/material.dart';
import 'menuDrawer.dart';

class LoginPage extends StatefulWidget {//classe represente la page global de login
  const LoginPage({super.key});//Constructeur

  @override
  State<LoginPage> createState() => _LoginPageState();// ceer un objet de la 2ème classe
}

class _LoginPageState extends State<LoginPage> {//classe responsable de la gestion de la page login ses methodes....

  bool _isObscure = true;//variable pour masquer le password
  bool _submitted = false;//verifier si l'utilisateur a cliqué sur login

  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController passwordController =
  TextEditingController();

  @override //redéfinir dispose() qui existe deja dans la classe State<LoginPage>
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) { //widget est le type de retour de la meth build
    return Scaffold(
      appBar: AppBar(
        title: const Text('Authentification'),
        backgroundColor: const Color(0xFF254638),
        foregroundColor: Colors.white,
        elevation: 16.0,
      ),

      body: SingleChildScrollView(
        child: Form(
          key: _formKey,

          autovalidateMode: AutovalidateMode.disabled,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const SizedBox(height: 50),

              const Text(
                'Welcome Back!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Login to your account',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              // Champ Email
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32.0,
                  vertical: 16.0,
                ),

                child: TextFormField(
                  controller: emailController,

                  keyboardType: TextInputType.emailAddress,

                  onChanged: (value) {
                    if (_submitted) {
                      _formKey.currentState!.validate();
                    }
                  },

                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.all(10.0),
                    prefixIcon: const Icon(Icons.mail),
                    labelText: 'Email',
                    hintText: 'Entrez votre email',

                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        emailController.clear();

                        if (_submitted) {
                          _formKey.currentState!.validate();
                        }
                      },
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Veuillez saisir votre email';
                    }
                    return null;
                  },
                ),
              ),

              // Champ Password
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32.0,
                  vertical: 16.0,
                ),

                child: TextFormField(
                  controller: passwordController,

                  obscureText: _isObscure,

                  onChanged: (value) {
                    if (_submitted) {
                      _formKey.currentState!.validate();
                    }
                  },

                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.all(10.0),
                    prefixIcon: const Icon(Icons.lock),
                    labelText: 'Mot de passe',
                    hintText: 'Entrez votre mot de passe',

                    suffixIcon: IconButton(
                      icon: Icon(
                        _isObscure
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),

                      onPressed: () {
                        setState(() {
                          _isObscure = !_isObscure;
                        });
                      },
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Veuillez saisir votre mot de passe';
                    }
                    return null;
                  },
                ),
              ),

              // Forgot Password
              TextButton(
                onPressed: () {},
                child: const Text('Forgot Password?'),
              ),

              // Bouton Login
              ElevatedButton(
                onPressed: () {

                  _submitted = true;

                  if (_formKey.currentState!.validate()) {

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MenuDrawer(),
                      ),
                    );

                  }
                },

                child: const Text('LOGIN'),
              ),

              const SizedBox(height: 30),

            ],
          ),
        ),
      ),
    );
  }
}