import 'package:flutter/material.dart';

class ProfileFormFields extends StatelessWidget {
  final TextEditingController firstNameCtrl;
  final TextEditingController lastNameCtrl;
  final TextEditingController bioCtrl;
  final TextEditingController passwordCtrl;
  final TextEditingController phoneCtrl;

  const ProfileFormFields({
    super.key,
    required this.firstNameCtrl,
    required this.lastNameCtrl,
    required this.bioCtrl,
    required this.passwordCtrl,
    required this.phoneCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _field('FIRST NAME', firstNameCtrl)),
            const SizedBox(width: 12),
            Expanded(child: _field('LAST NAME', lastNameCtrl)),
          ],
        ),
        const SizedBox(height: 12),
        _field('PHONE', phoneCtrl, keyboard: TextInputType.phone),
        const SizedBox(height: 12),
        _field('PASSWORD', passwordCtrl, obscure: true),
        const SizedBox(height: 12),
        _field('BIO', bioCtrl, maxLines: 4),
      ],
    );
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    bool obscure = false,
    int maxLines = 1,
    TextInputType? keyboard,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: obscure,
          maxLines: maxLines,
          keyboardType: keyboard,
          decoration: InputDecoration(
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
