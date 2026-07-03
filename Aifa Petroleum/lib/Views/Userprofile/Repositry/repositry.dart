import 'package:fbrinvoices/Core/Prefrences.dart';
import 'package:flutter/material.dart';

import '../models/Companydetails.dart';
import '../models/userProfile.dart';
import '../widgets/Preferencesetting.dart';

class ProfileRepository {
  static  String username= AppPreferences.getString(AppPreferences.username);
  static UserProfile getProfile() {
    return  UserProfile(
      initials: 'AR',
      fullName: username,
      designation: 'Chief Executive Officer',
      // companyName: '',
      totalInvoices: 1284,
      revenue: 'Rs28.7M',
      fbrRate: '93.5%',
    );
  }

  static List<CompanyDetail> getCompanyDetails() {
    return const [
      // CompanyDetail(
      //   icon: Icons.work_outline_rounded,
      //   title: 'Raza Industries Pvt Ltd',
      //   subtitle: 'NTN: 1234567-8',
      //   hasArrow: true,
      // ),
      CompanyDetail(
        icon: Icons.shield_outlined,
        title: 'FBR Registration',
        subtitle: 'STRN: PKR-8765432',
        badgeText: 'Active',
      ),
      CompanyDetail(
        icon: Icons.location_on_outlined,
        title: 'Lahore, Punjab',
        subtitle: 'Head Office',
        hasArrow: true,
      ),
    ];
  }

  static List<PreferenceSetting> getPreferences() {
    return  [
      PreferenceSetting(
        icon: Icons.wb_sunny_outlined,
        title: 'Light Mode',
        subtitle: 'Currently active',
        isEnabled: true,
      ),
      PreferenceSetting(
        icon: Icons.notifications_outlined,
        title: 'Push Notifications',
        subtitle: 'FBR approvals & alerts',
        isEnabled: true,
      ),
    ];
  }
}