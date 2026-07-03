class UserProfile {
  final String initials;
  final String fullName;
  final String designation;
  // final String companyName;
  final int totalInvoices;
  final String revenue;
  final String fbrRate;

  const UserProfile({
    required this.initials,
    required this.fullName,
    required this.designation,
    // required this.companyName,
    required this.totalInvoices,
    required this.revenue,
    required this.fbrRate,
  });
}