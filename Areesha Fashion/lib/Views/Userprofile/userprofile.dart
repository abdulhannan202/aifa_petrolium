import 'package:fbrinvoices/Views/loginpage.dart';
import 'package:flutter/material.dart';

import '../../Constraints/Constfonts.dart';
import '../../Controller/logoutrepo.dart';
import '../../Core/Prefrences.dart';
import 'Repositry/repositry.dart';
import 'models/Companydetails.dart';
import 'models/userProfile.dart';
import 'widgets/CompanyBadge.dart';
import 'widgets/CompanySectionCard.dart';
import 'widgets/Preferencesetting.dart';
import 'widgets/SectionLabel.dart';
import 'widgets/StatDivider.dart';
import 'widgets/StatItem.dart';
import 'widgets/avatorwidget.dart';
import 'widgets/colorswidget.dart';
import 'widgets/proffessionalsectioncard.dart';
import 'widgets/statuscard.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
    final profile = ProfileRepository.getProfile();
    final companyDetails = ProfileRepository.getCompanyDetails();
    final preferences = ProfileRepository.getPreferences();
    final username = AppPreferences.getString(AppPreferences.username);

    // Get initials from username
    final userInitials = getInitials(username);

    return Scaffold(
      backgroundColor: ProfileColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  Container(
                    color: ProfileColors.background,
                    padding: const EdgeInsets.fromLTRB(12, 18, 12, 16),
                    child: Column(
                      children: [
                        AvatarWidget(initials: userInitials), // Updated here
                        const SizedBox(height: 10),
                        Text(
                          username,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: ProfileColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          profile.designation,
                          style: const TextStyle(
                            fontSize: 11,
                            color: ProfileColors.textMedium,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // CompanyBadge(name: profile.companyName),
                      ],
                    ),
                  ),

                  // StatsCard(profile: profile),
                  const SizedBox(height: 18),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionLabel(title: 'COMPANY'),
                        CompanySectionCard(details: companyDetails),
                        const SizedBox(height: 18),

                        const SectionLabel(title: 'PREFERENCES'),
                        PreferencesSectionCard(settings: preferences),
                        const SizedBox(height: 18),
                        // ── Logout Button ──
                        _buildLogoutButton(context),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: () async {

          final logoutApi = LogoutApi();

          final isSuccess = await logoutApi.logout(context);

          if (isSuccess) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (_) => const LoginPage(),
              ),
                  (route) => false,
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Logout failed"),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFFFEE2E2),
              width: 1.5,
            ),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.logout_rounded,
                color: Color(0xFFEF4444),
                size: 20,
              ),
              SizedBox(width: 10),
              Text(
                'Logout',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFEF4444),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 0.5, thickness: 0.5, color: Color(0xFFF3F4F6));
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB), width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.home_rounded, size: 26, color: Colors.blue.shade500),
              const Icon(Icons.bar_chart_rounded, size: 26, color: Color(0xFFC4C9D4)),
              const Icon(Icons.receipt_long_outlined, size: 26, color: Color(0xFFC4C9D4)),
              const Icon(Icons.notifications_outlined, size: 26, color: Color(0xFFC4C9D4)),
            ],
          ),
        ),
      ),
    );
  }
}