import 'dart:io';
import 'package:excel/excel.dart';
import '../models/voucher_model.dart';
import '../utils/date_utils.dart';

class ExcelParser {
  static Future<List<VoucherData>> parseExcelFile(
      File file, String startingVoucherNo) async {
    final List<VoucherData> vouchers = [];

    try {
      final bytes = await file.readAsBytes();
      final excel = Excel.decodeBytes(bytes);
      final sheet = excel.tables[excel.tables.keys.first]!;

      print('Total rows in sheet: ${sheet.rows.length}');

      // Get headers from first row
      final headers = <String>[];
      for (var cell in sheet.rows[0]) {
        headers.add(_getCellValue(cell) ?? '');
      }
      
      // Filter out null/empty headers
      final validHeaders = headers.where((h) => h.isNotEmpty).toList();
      print('Valid Excel Headers: $validHeaders');

      // Process data rows
      for (int i = 1; i < sheet.rows.length; i++) {
        final row = sheet.rows[i];
        if (row.isEmpty || _isRowEmpty(row)) continue;

        final rowData = <String, dynamic>{};
        for (int j = 0; j < validHeaders.length; j++) {
          if (j < row.length) {
            rowData[validHeaders[j]] = _getCellValue(row[j]);
          }
        }

        print('Row $i: $rowData');

        final voucher = _createVoucherFromRow(
          rowData,
          startingVoucherNo,
          i - 1,
        );
        vouchers.add(voucher);
      }

      print('Successfully parsed ${vouchers.length} vouchers');
      return vouchers;
    } catch (e) {
      print('Error parsing Excel: $e');
      throw Exception('Failed to parse Excel file: $e');
    }
  }

static dynamic _getCellValue(dynamic cell) {
  if (cell == null) return null;

  try {
    if (cell is Data) {
      final raw = cell.value;

      // Handle CellValue subclasses
      final value = _unwrapCellValue(raw);

      if (value == null) return null;

      if (value is String) {
        return value.trim();
      } else if (value is num) {
        return value;
      } else if (value is DateTime) {
        return value.toIso8601String();
      } else if (value is bool) {
        return value;
      } else {
        return value.toString().trim();
      }
    } else {
      final value = _unwrapCellValue(cell);
      return value?.toString().trim();
    }
  } catch (e) {
    print('Cell parse error: $e');
    return cell.toString().trim();
  }
}

static dynamic _unwrapCellValue(dynamic raw) {
  if (raw == null) return null;

  // Handle different cell types
  if (raw is TextCellValue) return raw.value;        // String
  if (raw is DoubleCellValue) return raw.value;      // double
  if (raw is IntCellValue) return raw.value;         // int
  if (raw is BoolCellValue) return raw.value;        // bool
  if (raw is DateCellValue) return raw.asDateTimeLocal(); // DateTime
  if (raw is FormulaCellValue) return raw.formula;   // formula string
  if (raw is CellValue) return raw.toString();       // fallback

  // Fallback for other unexpected data types
  return raw;
}

  static bool _isRowEmpty(List<dynamic> row) {
    return row.every((cell) => 
        cell == null || 
        _getCellValue(cell) == null ||
        _getCellValue(cell).toString().trim().isEmpty
    );
  }

  static VoucherData _createVoucherFromRow(
      Map<String, dynamic> row, String startingVoucherNo, int index) {
    // Handle different possible header names
    final indusId = _getRowValue(row, ['Indus ID', 'IndusID']);
    final remarks = _getRowValue(row, ['Remarks']);
    final paidTo = _getRowValue(row, ['Paid to ', 'Paid to']);
    final amount = _getRowValue(row, ['Amount']);
    final words = _getRowValue(row, ['Words']);
    final dateValue = _getRowValue(row, ['Date']);

    // Combine remarks with Indus ID
    final combinedRemarks = indusId.isNotEmpty
        ? '$indusId - $remarks'
        : remarks;

    // Format date - handle different date formats
    String formattedDate = _formatDate(dateValue);

    return VoucherData(
      voucherNo: (int.parse(startingVoucherNo) + index).toString(),
      date: formattedDate,
      paidTo: paidTo,
      remarks: combinedRemarks,
      amount: amount.isNotEmpty ? amount : '0',
      words: words,
    );
  }

  static String _formatDate(dynamic dateValue) {
    if (dateValue == null) return '';
    
    if (dateValue is num) {
      return DateUtils.excelSerialToDate(dateValue.toInt());
    } else if (dateValue is String) {
      // Handle ISO date string like "2024-10-25T00:00:00.000Z"
      if (dateValue.contains('T')) {
        try {
          final dateTime = DateTime.parse(dateValue);
          final day = dateTime.day.toString().padLeft(2, '0');
          final month = dateTime.month.toString().padLeft(2, '0');
          final year = dateTime.year.toString();
          return '$day-$month-$year';
        } catch (e) {
          return dateValue;
        }
      }
      // Try to parse as number if it's a string
      try {
        final numericValue = double.tryParse(dateValue);
        if (numericValue != null) {
          return DateUtils.excelSerialToDate(numericValue.toInt());
        } else {
          return dateValue;
        }
      } catch (e) {
        return dateValue;
      }
    } else {
      return dateValue.toString();
    }
  }

  static String _getRowValue(Map<String, dynamic> row, List<String> possibleKeys) {
    for (var key in possibleKeys) {
      if (row.containsKey(key) && row[key] != null) {
        final value = row[key];
        if (value is String) {
          return value.isNotEmpty ? value : '';
        } else {
          return value.toString();
        }
      }
    }
    return '';
  }
}