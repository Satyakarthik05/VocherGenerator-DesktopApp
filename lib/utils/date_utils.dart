class DateUtils {
  /// Converts Excel date serial number to "DD-MM-YYYY"
  static String excelSerialToDate(int serial) {
    try {
      // Excel dates start from December 30, 1899
      final baseDate = DateTime(1899, 12, 30);
      final resultDate = baseDate.add(Duration(days: serial));
      
      final day = resultDate.day.toString().padLeft(2, '0');
      final month = resultDate.month.toString().padLeft(2, '0');
      final year = resultDate.year.toString();
      return '$day-$month-$year';
    } catch (e) {
      print('Error converting Excel date $serial: $e');
      return '01-01-1900';
    }
  }
}