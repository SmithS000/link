import 'package:flutter/material.dart';
import 'package:link/src/provider/auth_provider.dart';
import 'package:link/src/widgets/auth_exception.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isSubmitting = false;
  
void login() async {
  if (isSubmitting) return;
  if (!_formKey.currentState!.validate()) return;

  setState(() => isSubmitting = true);

  final auth = context.read<AuthProvider>();

  try {
    await auth.login(
      emailController.text.trim(),
      passwordController.text.trim(),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Login successfully")),
    );

    await Future.delayed(Duration(milliseconds: 500));

    Navigator.pushNamedAndRemoveUntil(
      context,
      "/main_layout",
      (route) => false,
    );

    emailController.clear();
    passwordController.clear();

  } on AuthException catch (e) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(e.message)),
    );

    if (!mounted) return;
    return; 
  } catch (e) {
    if (!mounted) return;

    print("Error with login function: $e");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Incorrect email or password")),
    );
  } finally {
    if (!mounted) return;
    setState(() => isSubmitting = false);
  }
}

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return SafeArea(
      top: false,
      bottom: false,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ClipPath(
                    clipper: const ShapeBorderClipper(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(200),
                        ),
                      ),
                    ),
                    child: Stack(
                      children: [
                        Container(
                          height: size.height * 0.30,
                          width: double.infinity,

                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.blueGrey[50],
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Text(
                            "Link",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        Positioned(
                          left: 10,
                          bottom: 20,
                          child: welcomeBanner(['Welcome to ', 'Link!']),
                        ),

                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.blueGrey[100],
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _textformfield(
                    emailController,
                    "Email",
                    (value) => value!.isEmpty ? "Enter email" : null,
                  ),
                  const SizedBox(height: 16),

                  _textformfield(
                    passwordController,
                    "Password",
                    (value) => value!.length < 6 ? "Min 6 characters" : null,
                    obscureText: true,
                  ),
                  const SizedBox(height: 24),

                  ElevatedButton(
                    onPressed: isSubmitting ? null : login,
                    child: const Text("Login"),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "/register");
                    },
                    child: const Text("Don't have an account? Register"),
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

Widget _textformfield(
  TextEditingController controller,
  String label,
  String? Function(String?) validator, {
  bool obscureText = false,
}) {
  return TextFormField(
    controller: controller,
    decoration: InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
    ),
    validator: validator,
    obscureText: obscureText,
  );
}

Widget welcomeBanner(List<String> text) {
  return RichText(
    text: TextSpan(
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      children: [
        TextSpan(
          text: text[0],
          style: const TextStyle(color: Colors.black),
        ),
        TextSpan(
          text: text[1],
          style: const TextStyle(color: Colors.blueGrey),
        ),
      ],
    ),
  );
}
