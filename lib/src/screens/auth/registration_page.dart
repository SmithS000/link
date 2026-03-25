import 'package:flutter/material.dart';
import 'package:link/src/provider/auth_provider.dart';
import 'package:link/src/services/location_services.dart';
import 'package:provider/provider.dart';

enum UserRole { attendee, organizer }

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  UserRole selectedRole = UserRole.attendee;
  bool isSubmiting = false;

  void register() async {
    if (isSubmiting) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() => isSubmiting = true);

    try {
      final userlocation = await LocationServices().requesttcurrentPosition();
      final lat = userlocation.latitude;
      final long = userlocation.longitude;

      final authRegistration = context.read<AuthProvider>();

      await authRegistration.register(
        firstNameController.text.trim(),
        lastNameController.text.trim(),
        emailController.text.trim().toLowerCase(),
        passwordController.text.trim(),
        lat,
        long
      );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Registration successfull")));

      Navigator.pushNamed(context, "/main_layout");

      print("First Name: ${firstNameController.text}");
      print("Last Name: ${lastNameController.text}");
      print("Email: ${emailController.text}");
      print("Password: ${passwordController.text}");
      print("Role: $selectedRole");
      print("latitude: $lat");
      print("longitude: $long");
    } catch (e) {
      print("error with Registration function: $e");

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Registration falied")));
    } finally {
      setState(() => isSubmiting = false);
      firstNameController.clear();
      lastNameController.clear();
      emailController.clear();
      passwordController.clear();
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();

    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(
      top: false,
      bottom: false,
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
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
                          "Create an account",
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

                const SizedBox(height: 24),
                _textformfield(
                  firstNameController,
                  "First name",
                  (value) => value!.isEmpty ? "Enter first name" : null,
                  selectedIcon: Icon(Icons.face_2),
                ),
                const SizedBox(height: 16),
                _textformfield(
                  lastNameController,
                  "Last name",
                  (value) => value!.isEmpty ? "Enter last name" : null,
                  selectedIcon: Icon(Icons.face),
                ),
                const SizedBox(height: 16),
                _textformfield(
                  emailController,
                  "Email",
                  (value) => value!.isEmpty ? "Enter email" : null,
                  selectedIcon: Icon(Icons.email_outlined),
                ),
                const SizedBox(height: 16),
                _textformfield(
                  passwordController,
                  "Password",
                  (value) => value!.length < 6 ? "Min 6 characters" : null,
                  obscureText: true,
                  selectedIcon: Icon(Icons.lock_outlined),
                ),
                const SizedBox(height: 16),
                // Role Selection
                DropdownButtonFormField<UserRole>(
                  value: selectedRole,
                  decoration: const InputDecoration(labelText: "Role"),
                  items: const [
                    DropdownMenuItem(
                      value: UserRole.attendee,
                      child: Text("Attendee"),
                    ),
                    DropdownMenuItem(
                      value: UserRole.organizer,
                      child: Text("Organizer"),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedRole = value!;
                    });
                  },
                ),

                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: isSubmiting ? null : register,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: const Text("Register"),
                  ),
                ),
                
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, "/login");
                  },
                  child: const Text("Already have an account? Login here"),
                ),
              ],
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
  Icon? selectedIcon,
}) {
  return TextFormField(
    controller: controller,
    decoration: InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
      prefixIcon: selectedIcon,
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
