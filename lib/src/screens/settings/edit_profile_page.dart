import 'dart:io';
import 'package:flutter/material.dart';
import 'package:link/src/widgets/profile_avatar_section.dart';
import 'package:link/src/widgets/profile_form_fields.dart';
import 'package:provider/provider.dart';
import 'package:link/src/provider/user_provider.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final bioCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  bool _initialized = false;

 Future<void> _updateProfile() async {
  final provider = context.read<ProfileProvider>();

  final confirmation = await showConfirmationDialog(
    context: context,
    title: "Confirm Update",
    message: "Are you sure you want to update your profile?",
  );

  if (confirmation != true) return;

  final phone = int.tryParse(phoneCtrl.text);
  if (phone == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Invalid phone number")),
    );
    return;
  }

  try {
    await provider.updateProfile(
      firstname: firstNameCtrl.text,
      lastname: lastNameCtrl.text,
      phone: phone,
      profileUrl: provider.userProfile?.profileImageUrl ?? '',
      bio: bioCtrl.text,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile updated successfully")),
    );
  } catch (e) {
    debugPrint("Update profile error: $e");

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile updated")),
    );
  }
}

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<ProfileProvider>();
      final profile = provider.userProfile;

      if (profile != null && !_initialized) {
        firstNameCtrl.text = profile.firstname;
        lastNameCtrl.text = profile.lastname;
        bioCtrl.text = profile.bio ?? '';
        phoneCtrl.text = profile.phone?.toString() ?? '';

        _initialized = true;
      }
    });
  }

  @override
  void dispose() {
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    bioCtrl.dispose();
    passwordCtrl.dispose();
    phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Consumer<ProfileProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          appBar: AppBar(
            backgroundColor: Theme.of(
              context,
            ).colorScheme.surface.withOpacity(0.4),
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                children: [
                  ProfileAvatarSection(provider: provider),
                  const SizedBox(height: 40),

                  ProfileFormFields(
                    firstNameCtrl: firstNameCtrl,
                    lastNameCtrl: lastNameCtrl,
                    bioCtrl: bioCtrl,
                    passwordCtrl: passwordCtrl,
                    phoneCtrl: phoneCtrl,
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          floatingActionButton: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: () async {
                  await _updateProfile();
                  await provider.loadProfile();
                },
                icon: const Icon(Icons.save),
                label: const Text('Save Changes'),
                style: ElevatedButton.styleFrom(),
              ),
            ),
          ),
        );
      },
    );
  }
}

Future<bool?> showConfirmationDialog({
  required BuildContext context,
  required String title,
  required String message,
  String confirmText = "Yes",
  String cancelText = "Cancel",
}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false, // user must choose
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmText),
          ),
        ],
      );
    },
  );
}
