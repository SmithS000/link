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
  bool _obscureText = true;

  // Design Colors from HTML
  final Color primary = const Color(0xFF4a40e0);
  final Color primaryDim = const Color(0xFF3d30d4);
  final Color background = const Color(0xFFf4f6ff);
  final Color surfaceContainerLowest = const Color(0xFFffffff);
  final Color surfaceContainerHigh = const Color(0xFFd2e4ff);
  final Color outline = const Color(0xFF68788f);

  void googleLogin(){
    
  }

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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Login successfully")));
      await Future.delayed(const Duration(milliseconds: 500));
      Navigator.pushNamedAndRemoveUntil(
        context,
        "/main_layout",
        (route) => false,
      );
    } on AuthException catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message)));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Incorrect email or password")),
      );
    } finally {
      if (mounted) setState(() => isSubmitting = false);
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: background,
      body: Stack(
        children: [
          // Background Decorative Blurs
          Positioned(
            top: 50,
            left: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: primary.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                // Curved Header
                ClipPath(
                  clipper: HeaderClipper(),
                  child: Container(
                    height: 310,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [primary, primaryDim],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: -30,
                          right: -30,
                          child: CircleAvatar(
                            radius: 80,
                            backgroundColor: Colors.white.withOpacity(0.1),
                          ),
                        ),
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Link",
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 64,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: -2,
                                ),
                              ),
                              Text(
                                "Welcome to Link!",
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 18,
                                  color: Colors.white.withOpacity(0.9),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Login Form Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Transform.translate(
                    offset: const Offset(0, -40),
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF203044).withOpacity(0.08),
                            blurRadius: 40,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel("Email"),
                            _buildTextField(
                              controller: emailController,
                              hint: "hello@kinetic-curator.com",
                              icon: Icons.mail_outline,
                              validator: (v) =>
                                  v!.isEmpty ? "Enter email" : null,
                            ),
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildLabel("Password"),
                                Text(
                                  "Forgot?",
                                  style: TextStyle(
                                    color: primary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            _buildTextField(
                              controller: passwordController,
                              hint: "••••••••",
                              icon: Icons.lock_outline,
                              obscureText: _obscureText,
                              validator: (v) =>
                                  v!.length < 6 ? "Min 6 chars" : null,
                              suffix: IconButton(
                                icon: Icon(
                                  _obscureText
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  size: 20,
                                  color: outline,
                                ),
                                onPressed: () => setState(
                                  () => _obscureText = !_obscureText,
                                ),
                              ),
                            ),
                            const SizedBox(height: 32),

                            // Login Button
                            SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton(
                                onPressed: isSubmitting ? null : login,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primary,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 8,
                                  shadowColor: primary.withOpacity(0.4),
                                ),
                                child: isSubmitting
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                    : const Text(
                                        "Login",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                            ),

                            const SizedBox(height: 24),
                            _buildSocialDivider(),
                            const SizedBox(height: 24),

                            // Social Buttons
                            Row(
                              children: [
                                _buildSocialButton(
                                  "Google",
                                  "https://lh3.googleusercontent.com/aida-public/AB6AXuBxCu2ZuSjeNll6AOxMH5dlRl8GcgDWQkETSxvAAHqEulRNdLcGTyuWRhua-3MFqBVRxtaYwhYxwc8GOhTelAnWFgvsn2yq_IJZ8vKfIMuhvNb1V2ZC8SMxH8-WzVTCk0Ri-IJj4rAFgajfbZjAjZQKZLwdT3HIp31V2z1gQtXCLg_-x_zul9VNa8DuQRPoelfswDaM-_EcyLSJAFEfM48y9_zEZc0DIhFcUIq23Y0eXfnghztZ0KS0LWRFFMTjtM-pdpw33dWKtV3y",
                                  
                                  
                                ),
                                const SizedBox(width: 12),
                                // _buildSocialButton(
                                //   "Apple",
                                //   null,
                                //   icon: Icons.apple,
                                // ),
                              ],
                            ),

                            const SizedBox(height: 32),
                            Center(
                              child: TextButton(
                                onPressed: () =>
                                    Navigator.pushNamed(context, "/register"),
                                child: RichText(
                                  text: TextSpan(
                                    style: TextStyle(
                                      color: outline,
                                      fontSize: 14,
                                    ),
                                    children: [
                                      const TextSpan(
                                        text: "Don't have an account? ",
                                      ),
                                      TextSpan(
                                        text: "Register",
                                        style: TextStyle(
                                          color: primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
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

                // Footer
                Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Column(
                    children: [
                      const Text(
                        "",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text("", style: TextStyle(color: outline, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          color: outline,
          fontSize: 10,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required String? Function(String?) validator,
    bool obscureText = false,
    Widget? suffix,
  }) {
    return TextFormField(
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
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primary.withOpacity(0.4), width: 2),
        ),
      ),
    );
  }

  Widget _buildSocialDivider() {
    return Row(
      children: [
        Expanded(child: Divider(color: background, thickness: 2)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "SOCIAL CONNECT",
            style: TextStyle(
              color: outline,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Expanded(child: Divider(color: background, thickness: 2)),
      ],
    );
  }

  Widget _buildSocialButton(
    String label, 
    String? imageUrl, 
  // VoidCallback ontap,
  {IconData? icon}) {
    return Expanded(
      child: OutlinedButton(
        onPressed: (){},
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12),
          side: BorderSide(color: background),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: background.withOpacity(0.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (imageUrl != null)
              Image.network(imageUrl, height: 20)
            else
              Icon(icon, color: primary, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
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
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 60,
      size.width,
      size.height - 60,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
