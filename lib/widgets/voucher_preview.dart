import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/voucher_model.dart';
import 'voucher_template.dart';

class VoucherPreview extends StatefulWidget {
  final List<VoucherData> vouchers;

  const VoucherPreview({super.key, required this.vouchers});

  @override
  State<VoucherPreview> createState() => _VoucherPreviewState();
}

class _VoucherPreviewState extends State<VoucherPreview> {
  void _printVouchers() async {
    await Printing.layoutPdf(
      onLayout: (format) => _generatePdf(format),
    );
  }

  Future<Uint8List> _generatePdf(PdfPageFormat format) async {
    final pdf = pw.Document();

    // Calculate how many pages we need (2 vouchers per page)
    final totalPages = (widget.vouchers.length / 2).ceil();

    for (int pageIndex = 0; pageIndex < totalPages; pageIndex++) {
      final startIndex = pageIndex * 2;
      final endIndex = startIndex + 2;
      final vouchersForPage = widget.vouchers.sublist(
        startIndex,
        endIndex > widget.vouchers.length ? widget.vouchers.length : endIndex,
      );

      pdf.addPage(
        pw.Page(
          pageFormat: format,
          margin: const pw.EdgeInsets.all(20),
          build: (pw.Context context) {
            return pw.Column(
              children: [
                for (int i = 0; i < vouchersForPage.length; i++)
                  pw.Column(
                    children: [
                      _buildPdfVoucher(vouchersForPage[i]),
                      if (i < vouchersForPage.length - 1)
                        pw.SizedBox(height: 40),
                    ],
                  ),
              ],
            );
          },
        ),
      );
    }

    return await pdf.save();
  }

  pw.Widget _buildPdfVoucher(VoucherData voucher) {
    return pw.Container(
      width: double.infinity,
      height: 350,
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.black, width: 1.5),
      ),
      padding: const pw.EdgeInsets.all(16),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Header
          pw.Center(
            child: pw.Column(
              children: [
                pw.Text(
                  'SRI MANJUNATH TECHNICAL SERVICES',
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    fontSize: 16,
                  ),
                  textAlign: pw.TextAlign.center,
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  'MCH NUMBER 8-3-1113/2D, OPP CHOP STICKS RESTARUANT, KESAVA NAGAR, SRINAGAR COLONY, HYDERABAD-500073',
                  style: pw.TextStyle(
                    fontSize: 10,
                    fontWeight: pw.FontWeight.bold,
                  ),
                  textAlign: pw.TextAlign.center,
                ),
                pw.SizedBox(height: 8),
                pw.Text(
                  'PAYMENT DEBIT VOUCHER',
                  style: pw.TextStyle(
                    fontSize: 14,
                    fontWeight: pw.FontWeight.bold,
                    decoration: pw.TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),

          pw.SizedBox(height: 16),

          // Voucher No & Date
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              _buildPdfUnderlinedText('Voucher No -', voucher.voucherNo, 120),
              _buildPdfUnderlinedText('Date -', voucher.date, 120),
            ],
          ),

          pw.SizedBox(height: 12),

          // A/C Head
          _buildPdfUnderlinedText('A/C Head', 'Civil & Electrical', 400),

          pw.SizedBox(height: 12),

          // Paid To
          _buildPdfUnderlinedText('Paid To Mr', voucher.paidTo, 400),

          pw.SizedBox(height: 12),

          // Towards
          _buildPdfUnderlinedText('Towards', voucher.remarks, 400),

          pw.SizedBox(height: 12),

          // Cash/Cheque Details
          _buildPdfCashChequeRow(voucher),

          pw.SizedBox(height: 12),

          // Amount Row
          _buildPdfAmountRow(voucher),

          pw.Spacer(),

          // Signature Section
          _buildPdfSignatureSection(),
        ],
      ),
    );
  }

  pw.Widget _buildPdfUnderlinedText(String label, String value, double width) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          label,
          style: const pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            fontSize: 12,
          ),
        ),
        pw.SizedBox(width: 4),
        pw.Container(
          width: width,
          height: 20,
          decoration: pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(color: PdfColors.black, width: 1),
            ),
          ),
          child: pw.Text(
            value,
            style: const pw.TextStyle(fontSize: 12),
          ),
        ),
      ],
    );
  }
pw.Widget _buildPdfCashChequeRow(VoucherData voucher) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(left: 0), // decrease left margin
    child: pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      mainAxisAlignment: pw.MainAxisAlignment.start,
      children: [
        // Cash/Cheque/DD No
        pw.Text(
          'By Cash/Cheque/DD No : ',
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            fontSize: 10,
          ),
        ),
        pw.Container(
          width: 32,
          height: 18,
          alignment: pw.Alignment.center,
          decoration: pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(color: PdfColors.black, width: 1),
            ),
          ),
          child: pw.Text(
            'Cash',
            style: pw.TextStyle(fontSize: 10),
          ),
        ),
        pw.SizedBox(width: 8),

        // Date
        pw.Text(
          'Date : ',
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            fontSize: 10,
          ),
        ),
        pw.Container(
          width: 65,
          height: 18,
          alignment: pw.Alignment.center,
          decoration: pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(color: PdfColors.black, width: 1),
            ),
          ),
          child: pw.Text(
            voucher.date,
            style: pw.TextStyle(fontSize: 10),
          ),
        ),
        pw.SizedBox(width: 8),

        // On Rupees
        pw.Text(
          'On Rupees : ',
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            fontSize: 10,
          ),
        ),
        pw.Expanded(
          child: pw.Container(
            height: 18,
            alignment: pw.Alignment.centerLeft,
            decoration: pw.BoxDecoration(
              border: pw.Border(
                bottom: pw.BorderSide(color: PdfColors.black, width: 1),
              ),
            ),
            child: pw.Text(
              voucher.words,
              style: pw.TextStyle(fontSize: 10),
            ),
          ),
        ),
      ],
    ),
  );
}


  pw.Widget _buildPdfAmountRow(VoucherData voucher) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(left: 50),
      child: pw.Row(
        mainAxisSize: pw.MainAxisSize.min,
        children: [
          // Rs Box
          pw.Container(
            width: 40,
            padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            decoration: pw.BoxDecoration(
              color: PdfColors.black,
              borderRadius: const pw.BorderRadius.only(
                topLeft: pw.Radius.circular(4),
                bottomLeft: pw.Radius.circular(4),
              ),
            ),
            child: pw.Text(
              'Rs',
              style: pw.TextStyle(
                color: PdfColors.white,
                fontWeight: pw.FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          // Amount Box
          pw.Container(
            width: 100,
            padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.black),
              borderRadius: const pw.BorderRadius.only(
                topRight: pw.Radius.circular(4),
                bottomRight: pw.Radius.circular(4),
              ),
            ),
            child: pw.Text(
              voucher.amount,
              style: const pw.TextStyle(
                fontSize: 12,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildPdfSignatureSection() {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Column(
          children: [
            pw.Container(
              width: 140,
              height: 1,
              color: PdfColors.black,
            ),
            pw.SizedBox(height: 4),
            pw.Text(
              'Prepared By',
              style: const pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
        pw.Column(
          children: [
            pw.Container(
              width: 140,
              height: 1,
              color: PdfColors.black,
            ),
            pw.SizedBox(height: 4),
            pw.Text(
              'Receivers Signature',
              style: const pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Print Button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _printVouchers,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade600,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text(
              'Print Vouchers',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        
        const SizedBox(height: 16),

        // Vouchers Preview
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  for (int i = 0; i < widget.vouchers.length; i += 2)
                    Container(
                      margin: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          VoucherTemplate(voucher: widget.vouchers[i]),
                          if (i + 1 < widget.vouchers.length) 
                            const SizedBox(height: 20),
                          if (i + 1 < widget.vouchers.length)
                            VoucherTemplate(voucher: widget.vouchers[i + 1]),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Summary
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Vouchers: ${widget.vouchers.length}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Total Pages: ${(widget.vouchers.length / 2).ceil()}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}