import 'package:flutter/material.dart';
import '../models/voucher_model.dart';

class VoucherTemplate extends StatelessWidget {
  final VoucherData voucher;

  const VoucherTemplate({super.key, required this.voucher});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 380,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1.5),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Center(
            child: Column(
              children: [
                Text(
                  'SRI MANJUNATH TECHNICAL SERVICES',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4),
                Text(
                  'MCH NUMBER 8-3-1113/2D, OPP CHOP STICKS RESTARUANT, KESAVA NAGAR, SRINAGAR COLONY, HYDERABAD-500073',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8),
                Text(
                  'PAYMENT DEBIT VOUCHER',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Voucher No & Date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildUnderlinedText('Voucher No -', voucher.voucherNo, 120),
              _buildUnderlinedText('Date -', voucher.date, 120),
            ],
          ),

          const SizedBox(height: 12),

          // A/C Head
          _buildUnderlinedText('A/C Head', 'Civil & Electrical', 400),

          const SizedBox(height: 12),

          // Paid To
          _buildUnderlinedText('Paid To Mr', voucher.paidTo, 400),

          const SizedBox(height: 12),

          // Towards
          _buildUnderlinedText('Towards', voucher.remarks, 400),

          const SizedBox(height: 12),

          // Cash/Cheque Details
          _buildCashChequeRow(),

          const SizedBox(height: 12),

          // Amount Row
          _buildAmountRow(),

          const Spacer(),

          // Signature Section
          _buildSignatureSection(),
        ],
      ),
    );
  }

  Widget _buildUnderlinedText(String label, String value, double width) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
        const SizedBox(width: 4),
        Container(
          width: width,
          height: 20,
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.black)),
          ),
          child: Text(
            value,
            style: const TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildCashChequeRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Cash/Cheque/DD No
        const Text(
          'By Cash/Cheque/DD No :',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
        const SizedBox(width: 4),
        Container(
          width: 40,
          height: 20,
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.black)),
          ),
          child: const Text(
            'Cash',
            style: TextStyle(fontSize: 12),
          ),
        ),

        const SizedBox(width: 8),

        // Date
        const Text(
          'Date :',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
        const SizedBox(width: 4),
        Container(
          width: 80,
          height: 20,
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.black)),
          ),
          child: Text(
            voucher.date,
            style: const TextStyle(fontSize: 12),
          ),
        ),

        const SizedBox(width: 8),

        // On Rupees
        const Text(
          'On Rupees :',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Container(
            height: 20,
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.black)),
            ),
            child: Text(
              voucher.words,
              style: const TextStyle(fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAmountRow() {
    return Container(
      margin: const EdgeInsets.only(left: 50),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Rs Box
          Container(
            width: 40,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            decoration: const BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(4),
                bottomLeft: Radius.circular(4),
              ),
            ),
            child: const Text(
              'Rs',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          // Amount Box
          Container(
            width: 100,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(4),
                bottomRight: Radius.circular(4),
              ),
            ),
            child: Text(
              voucher.amount,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignatureSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            Container(
              width: 140,
              height: 1,
              color: Colors.black,
            ),
            const SizedBox(height: 4),
            const Text(
              'Prepared By',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
        Column(
          children: [
            Container(
              width: 140,
              height: 1,
              color: Colors.black,
            ),
            const SizedBox(height: 4),
            const Text(
              'Receivers Signature',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }
}