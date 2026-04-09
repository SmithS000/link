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
  bool _obscureText = true;

  // Theme Colors from Design
  final Color primary = const Color(0xFF4a40e0);
  final Color primaryContainer = const Color(0xFF9795ff);
  final Color background = const Color(0xFFf4f6ff);
  final Color surfaceContainerLowest = const Color(0xFFffffff);
  final Color surfaceContainerHigh = const Color(0xFFd2e4ff);
  final Color outline = const Color(0xFF68788f);
  final Color onSurfaceVariant = const Color(0xFF4d5d73);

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
          long);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Registration successful")),
      );

      Navigator.pushNamed(context, "/main_layout");
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Registration failed")),
      );
    } finally {
      if (mounted) setState(() => isSubmiting = false);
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
    return Scaffold(
      backgroundColor: background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Kinetic Header Section
            ClipPath(
              clipper: HeaderClipper(),
              child: Container(
                height: 310,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primary, primary.withBlue(200)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      bottom: -50,
                      right: -50,
                      child: CircleAvatar(
                        radius: 100,
                        backgroundColor: Colors.white.withOpacity(0.1),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Create an account",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -1.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text.rich(
                              TextSpan(
                                text: "Welcome to ",
                                style: TextStyle(color: Colors.white, fontSize: 16),
                                children: [
                                  TextSpan(
                                    text: "Link!",
                                    style: TextStyle(color: Color(0xFF89f5e7), fontWeight: FontWeight.bold, fontSize: 40),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Form Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Transform.translate(
                offset: const Offset(0, -30),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF203044).withOpacity(0.06),
                        blurRadius: 40,
                        offset: const Offset(0, 20),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Name Row
                        Row(
                          children: [
                            Expanded(
                              child: _buildInputLabelAndField(
                                label: "First Name",
                                controller: firstNameController,
                                hint: "John",
                                icon: Icons.face_outlined,
                                validator: (v) => v!.isEmpty ? "Required" : null,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildInputLabelAndField(
                                label: "Last Name",
                                controller: lastNameController,
                                hint: "Doe",
                                icon: Icons.face_outlined,
                                validator: (v) => v!.isEmpty ? "Required" : null,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _buildInputLabelAndField(
                          label: "Email Address",
                          controller: emailController,
                          hint: "john.doe@example.com",
                          icon: Icons.mail_outline,
                          validator: (v) => v!.isEmpty ? "Enter email" : null,
                        ),
                        const SizedBox(height: 20),
                        _buildInputLabelAndField(
                          label: "Password",
                          controller: passwordController,
                          hint: "••••••••••••",
                          icon: Icons.lock_outline,
                          obscureText: _obscureText,
                          validator: (v) => v!.length < 6 ? "Min 6 chars" : null,
                          suffix: IconButton(
                            icon: Icon(_obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined, size: 20, color: outline),
                            onPressed: () => setState(() => _obscureText = !_obscureText),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Role Selection
                        // Text(
                        //   "ACCOUNT ROLE",
                        //   style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: onSurfaceVariant, letterSpacing: 1.2),
                        // ),
                        // const SizedBox(height: 8),
                        // Container(
                        //   padding: const EdgeInsets.all(6),
                        //   decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(16)),
                        //   child: Row(
                        //     children: [
                        //       _buildRoleButton("Attendee", Icons.person_outline, UserRole.attendee),
                        //       const SizedBox(width: 8),
                        //       _buildRoleButton("Organizer", Icons.event_seat_outlined, UserRole.organizer),
                        //     ],
                        //   ),
                        // ),

                        const SizedBox(height: 32),

                        // Register Button
                        SizedBox(
                          width: double.infinity,
                          height: 60,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [primary, primaryContainer]),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [BoxShadow(color: primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 6))],
                            ),
                            child: ElevatedButton(
                              onPressed: isSubmiting ? null : register,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              child: isSubmiting
                                  ? const CircularProgressIndicator(color: Colors.white)
                                  : const Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text("Register", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                                        SizedBox(width: 8),
                                        Icon(Icons.arrow_forward, color: Colors.white),
                                      ],
                                    ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),
                        Center(
                          child: TextButton(
                            onPressed: () => Navigator.pushNamed(context, "/login"),
                            child: RichText(
                              text: TextSpan(
                                style: TextStyle(color: onSurfaceVariant, fontSize: 14),
                                children: [
                                  const TextSpan(text: "Already have an account? "),
                                  TextSpan(text: "Login here", style: TextStyle(color: primary, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Terms Footer
            Padding(
              padding: const EdgeInsets.only(bottom: 40, left: 40, right: 40),
              child: Text(
                "By creating an account, you agree to our Terms of Service and Privacy Policy.",
                textAlign: TextAlign.center,
                style: TextStyle(color: onSurfaceVariant, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputLabelAndField({
    required String label,
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required String? Function(String?) validator,
    bool obscureText = false,
    Widget? suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: onSurfaceVariant, letterSpacing: 1.2),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: outline.withOpacity(0.5)),
            prefixIcon: Icon(icon, color: outline, size: 20),
            suffixIcon: suffix,
            filled: true,
            fillColor: background,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: primary.withOpacity(0.4), width: 2)),
          ),
        ),
      ],
    );
  }

  Widget _buildRoleButton(String label, IconData icon, UserRole role) {
    bool isSelected = selectedRole == role;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedRole = role),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? surfaceContainerLowest : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)] : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: isSelected ? primary : onSurfaceVariant),
              const SizedBox(width: 8),
              Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isSelected ? primary : onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }
}

class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 60);
    path.quadraticBezierTo(size.width / 2, size.height + 60, size.width, size.height - 60);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}