// In your daterangefilterforrecentactivity.dart file
import '../Models/RecentActivity.dart';
import '../Models/invoice_trend.dart';

class DateRangeFilter {
  static DateTime parseDate(String dateStr) {
    try {
      if (dateStr.isEmpty) return DateTime.now();
      DateTime parsedDate = DateTime.parse(dateStr);
      return DateTime(parsedDate.year, parsedDate.month, parsedDate.day);
    } catch (e) {
      print('Error parsing date: $dateStr - $e');
      return DateTime.now();
    }
  }



  static List<RecentData> filterRecentDataByDateRange(
      List<RecentData> recentList,
      String fromDate,
      String toDate,
      ) {
    final startDate = DateTime.parse(fromDate);
    final endDate = DateTime.parse(toDate);

    return recentList.where((recent) {
      if (recent.createdDate == null) return false;
      final createdDate = parseDate(recent.createdDate.toString());
      return createdDate.isAfter(startDate.subtract(const Duration(days: 1))) &&
          createdDate.isBefore(endDate.add(const Duration(days: 1)));
    }).toList();
  }
}