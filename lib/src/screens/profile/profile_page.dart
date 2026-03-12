import 'package:flutter/material.dart';
import 'package:link/src/provider/theme_provider.dart';
import 'package:link/src/widgets/profile_card.dart';
import 'package:link/src/widgets/settingSections.dart';
import 'package:link/src/widgets/settingTile.dart';
import 'package:link/src/widgets/switchTiles.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = (context).watch<ThemeProvider>();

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
                    username: "Habibti",
                    email: "habibti@gmail.com",
                    image: "assets/image_2.jpg",
                    onTap: () {
                      navigateTo("/settings", context);
                    },
                  ),
                ],
              ),
              Settingsections(
                title: "Settings",
                children: [
                  Settingtile(
                    title: "change password",
                    subtitle: "",
                    onTap: () {},
                  ),
                  Settingtile(
                    title: "Log out",
                    subtitle: "",
                    onTap: () {
                    },
                  ),
                  Switchtiles(
                    title: "darkmode",
                    value: theme.isdarkmode,
                    onChange: theme.themeToggler,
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
