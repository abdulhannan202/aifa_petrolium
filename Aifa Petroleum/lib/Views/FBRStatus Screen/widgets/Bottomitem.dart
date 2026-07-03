import 'package:fbrinvoices/Views/FBRStatus%20Screen/widgets/colorsfbr.dart';
import 'package:flutter/material.dart';

class BottomItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const BottomItem({
    super.key,
    required this.icon,
    required this.activeIcon,
    required this.title,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? FBRColors.navActive : FBRColors.navInactive;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Active item has a pill background
          if (isSelected)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: FBRColors.navActiveBg,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(activeIcon, color: color, size: 22),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Icon(icon, color: color, size: 22),
            ),
          const SizedBox(height: 3),
          Text(
            title,
            style: TextStyle(
              color: color,
              fontWeight:
              isSelected ? FontWeight.w700 : FontWeight.w500,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
