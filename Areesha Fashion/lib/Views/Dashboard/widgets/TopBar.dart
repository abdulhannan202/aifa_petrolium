import 'package:fbrinvoices/Core/Prefrences.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Constraints/Constfonts.dart';
import 'colorswidget.dart';

class TopBar extends StatelessWidget {
  final int? badgescount;
  TopBar({required this.badgescount,super.key});

  String getInitials(String username) {
    if (username.isEmpty) return 'AR'; // Default fallback

    // Split the username by spaces
    List<String> nameParts = username.trim().split(' ');

    if (nameParts.length == 1) {
      // If only one name, take first two letters
      String singleName = nameParts[0];
      if (singleName.length >= 2) {
        return singleName.substring(0, 2).toUpperCase();
      } else {
        return singleName.toUpperCase();
      }
    } else {
      // Take first letter of first word and first letter of last word
      String firstInitial = nameParts[0][0];
      String lastInitial = nameParts[nameParts.length - 1][0];
      return (firstInitial + lastInitial).toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    final username = AppPreferences.getString(AppPreferences.username);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:  [
            SizedBox(height: 2),
            Text(
              username,
              style: TextStyle(
                fontFamily: ConstFonts.headingfont,
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: DashboardColors.textDark,
              ),
            ),
          ],
        ),
        Row(
          children: [
            // Bell icon
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: DashboardColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(
                    Icons.notifications_none_rounded,
                    color: DashboardColors.textDark,
                    size: 24,
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        // color: DashboardColors.red,
                        // shape: BoxShape.circle,
                      ),
                      child: Text("${badgescount}",style: TextStyle(fontSize: 8),),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            // Avatar
            Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xff667EEA), Color(0xff764BA2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: Text(
                getInitials(username),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}