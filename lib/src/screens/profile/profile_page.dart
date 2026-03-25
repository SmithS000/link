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
    try {
      await Provider.of<AuthProvider>(context, listen: false).logout();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to log out")));

      print("error with logout function: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = (context).watch<ThemeProvider>();
    final user = (context).watch<ProfileProvider>().profile;

    return SafeArea(
      top: false,
      bottom: false,
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(children: [ClipRRect(child: Container())]),
              Settingsections(
                title: "",
                children: [
                  ProfileCard(
                    username: user!.lastname,
                    email: user.email,
                    image: user.profileImageUrl ?? "assets/image_2.jpg",
                    onTap: () {
                      navigateTo("/settings", context);
                    },
                  ),
                ],
              ),
              Settingsections(
                title: "Account",
                children: [
                  Settingtile(
                    icon: Icon(Icons.lock_outline),
                    title: "Password & security",
                    onTap: () {},
                  ),
                  Divider(),
                  Settingtile(
                    icon: Icon(Icons.notifications_none_outlined),
                    title: "Notification",
                    onTap: () {
                      navigateTo("/notication", context);
                    },
                  ),
                  Divider(),
                  Settingtile(
                    icon: Icon(Icons.supervised_user_circle_sharp),
                    title: "Language",
                    onTap: () {},
                  ),
                ],
              ),


////////////////////////////////////////////////////////////////////////////////
              SizedBox(height: 10),
              Settingsections(
                title: "Preferences",
                children: [
                  Switchtiles(
                    title: "darkmode",
                    value: theme.isDarkMode,
                    onChange: theme.themeToggler,
                  ),
                  Divider(),

                  Settingtile(
                    icon: Icon(Icons.supervised_user_circle_sharp),
                    title: "About us",
                    onTap: () {},
                  ),
                ],
              ),



////////////////////////////////////////////////////////////////////////////////
              SizedBox(height: 10),

              Settingsections(
                title: "Setting",
                children: [
                  Settingtile(
                    icon: Icon(Icons.logout_outlined),
                    title: "Log out",
                    onTap: () {
                      logout();
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void navigateTo(String route, BuildContext context) {
  Navigator.pushNamed(context, route);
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
