class DateFilterHelper {

  static Map<String, String> getRange(String value) {

    final now = DateTime.now();

    DateTime from;
    DateTime to;

    /// CUSTOM RANGE
    if (value.startsWith("Custom Range|")) {

      final parts = value.split("|");

      if (parts.length >= 3) {

        from = DateTime.parse(parts[1]);
        to = DateTime.parse(parts[2]);

      } else {

        from = now;
        to = now;
      }

    } else {

      switch (value) {

        case "Today":
          from = DateTime(now.year, now.month, now.day);
          to = now;
          break;

        case "This Week":
          from = now.subtract(const Duration(days: 7));
          to = now;
          break;

        case "This Month":
          from = now.subtract(const Duration(days: 30));
          to = now;
          break;

        default:
          from = now;
          to = now;
      }
    }

    String format(DateTime d) {
      return "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
    }

    return {
      "from": format(from),
      "to": format(to),
    };
  }
}