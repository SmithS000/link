import 'package:flutter/material.dart';
import 'package:link/src/provider/auth_provider.dart';
import 'package:link/src/provider/theme_provider.dart';
import 'package:link/src/provider/user_provider.dart';
import 'package:link/src/widgets/profile_card.dart';
import 'package:link/src/widgets/settingSections.dart';
import 'package:link/src/widgets/settingTile.dart';
import 'package:link/src/widgets/switchTiles.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  void logout() async {
    final confirmation = await showConfirmationDialog(
      context: context,
      title: "Confirm Logout",
      message: "Are you sure you want to logout?",
    );
    try {
      if (confirmation != true) return;

      await Provider.of<AuthProvider>(context, listen: false).logout();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Failed to log out")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    final provider = context.watch<ProfileProvider>();
    final user = provider.userProfile;

    return Scaffold(
      body: SafeArea(
        child: provider.isloading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15.0,
                    vertical: 50,
                  ),
                  child: Column(
                    children: [
                      Settingsections(
                        title: "",
                        children: [
                          ProfileCard(
                            username: user?.firstname ?? "No name",
                            email: user?.email ?? "No email",
                            imageUrl: user?.profileImageUrl ?? "",
                            onTap: () {
                              navigateTo("/edit", context);
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Settingsections(
                        title: "Account",
                        children: [
                          Settingtile(
                            icon: const Icon(Icons.lock_outline),
                            title: "Password & security",
                            onTap: () {},
                          ),
                          const Divider(),

                          Settingtile(
                            icon: const Icon(Icons.notifications_none_outlined),
                            title: "Notification",
                            onTap: () {
                              navigateTo("/notification", context);
                            },
                          ),
                          const Divider(),

                          Settingtile(
                            icon: const Icon(Icons.language),
                            title: "Language",
                            onTap: () {
                              navigateTo("/edit", context);
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Settingsections(
                        title: "Preferences",
                        children: [
                          Switchtiles(
                            title: "Dark mode",
                            value: theme.isDarkMode,
                            onChange: theme.themeToggler,
                          ),
                          const Divider(),

                          ExpansionTile(
                            leading: const Icon(Icons.info_outline),
                            title: const Text("Organizer"),
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8.0,
                                  horizontal: 20,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Add Event"),
                                    IconButton(
                                      onPressed: () {
                                        navigateTo("/event", context);
                                      },
                                      icon: Icon(
                                        Icons.arrow_forward_ios_outlined,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8.0,
                                  horizontal: 20,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Update my Events"),
                                    IconButton(
                                      onPressed: () {
                                        navigateTo("", context);
                                      },
                                      icon: Icon(
                                        Icons.arrow_forward_ios_outlined,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Settingsections(
                        title: "Settings",
                        children: [
                          Settingtile(
                            icon: const Icon(Icons.logout_outlined),
                            title: "Log out",
                            onTap: logout,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

void navigateTo(String route, BuildContext context) {
  Navigator.pushNamed(context, route);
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
