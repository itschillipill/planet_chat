import 'package:flutter/material.dart';

import '../pages/profile_page.dart';

class MenuButton extends StatelessWidget {
  const MenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      popUpAnimationStyle: AnimationStyle(curve: Curves.bounceInOut),
      icon: Icon(Icons.menu),
      position: PopupMenuPosition.under,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      itemBuilder: (context) {
        return [
          PopupMenuItem(child: Text("Настройки"), onTap: () {}),
          PopupMenuItem(
            child: Text("Профиль"),
            onTap: () => Navigator.push(context, ProfilePage.route()),
          ),
          PopupMenuItem(child: Text("О приложении"), onTap: () {}),
        ];
      },
    );
  }
}
