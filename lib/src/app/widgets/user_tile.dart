import 'package:flutter/material.dart';
import 'package:planet_chat/src/user/app_user.dart';

class UserTile extends StatelessWidget {
  final AppUser user;
  final bool isSelected;
  final double avatarRadius;
  final VoidCallback onTap;

  const UserTile({
    super.key,
    required this.user,
    required this.isSelected,
    required this.avatarRadius,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(avatarRadius * 0.5),
      hoverColor: Colors.blue.withOpacity(0.1),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4.0),
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(avatarRadius * 0.5),
          color: isSelected ? Colors.blue : null,
        ),
        child: Row(
          children: [
            CircleAvatar(radius: avatarRadius, child: Text(user.id)),
            const SizedBox(width: 12),
            Text(
              "${user.name}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
