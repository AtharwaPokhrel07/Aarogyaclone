import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class PaymentHistoryScreen extends StatefulWidget {
  const PaymentHistoryScreen({super.key});

  @override
  State<PaymentHistoryScreen> createState() => _PaymentHistoryScreenState();
}

class _PaymentHistoryScreenState extends State<PaymentHistoryScreen> {
  String _selectedFilter = 'All';
  static const List<String> _filters = ['All', 'Paid', 'Pay at Clinic', 'Refunded'];

  @override
  Widget build(BuildContext context) {
    final all = context.watch<AppStateViewModel>().transactions;
    final filtered = all.where((t) {
      if (_selectedFilter == 'All') return true;
      return t.status.label == _selectedFilter;
    }).toList();

    final totalPaid = all
        .where((t) => t.status == PaymentStatus.paid)
        .fold<int>(0, (sum, t) => sum + t.totalAmount);

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Payments & Receipts',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: aarogyaCardDecoration(),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AarogyaColors.lightTeal,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.account_balance_wallet_outlined,
                      color: AarogyaColors.teal,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total Digital Payments',
                          style: TextStyle(
                            fontSize: 13,
                            color: AarogyaColors.grey,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'NPR $totalPaid',
                          style: const TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: AarogyaColors.dark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${all.length} records',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AarogyaColors.blue,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filters.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final f = _filters[index];
                final selected = _selectedFilter == f;
                return ChoiceChip(
                  label: Text(f),
                  selected: selected,
                  selectedColor: AarogyaColors.blue,
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: selected ? AarogyaColors.blue : AarogyaColors.border,
                  ),
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AarogyaColors.grey,
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                  ),
                  onSelected: (_) => setState(() => _selectedFilter = f),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'No payment transactions in this filter.',
                      style: TextStyle(color: AarogyaColors.grey),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final txn = filtered[index];
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  PaymentReceiptScreen(transaction: txn),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: aarogyaCardDecoration(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      txn.doctorName,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: AarogyaColors.dark,
                                      ),
                                    ),
                                  ),
                                  _PaymentStatusPill(status: txn.status),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${txn.hospital} · ${txn.method.label}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AarogyaColors.grey,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Divider(height: 1, color: AarogyaColors.border),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Text(
                                    formatReadableDate(txn.date),
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AarogyaColors.grey,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    'NPR ${txn.formattedTotal}',
                                    style: const TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.bold,
                                      color: AarogyaColors.dark,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const Icon(
                                    Icons.chevron_right,
                                    color: AarogyaColors.blue,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class PaymentReceiptScreen extends StatelessWidget {
  final PaymentTransactionModel transaction;

  const PaymentReceiptScreen({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Payment Receipt',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: aarogyaCardDecoration(),
            child: Column(
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  width: 48,
                  height: 48,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.receipt_long_outlined,
                    size: 42,
                    color: AarogyaColors.teal,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Aarogya Consultation Receipt',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 6),
                _PaymentStatusPill(status: transaction.status),
                const SizedBox(height: 16),
                Text(
                  'NPR ${transaction.formattedTotal}',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.blue,
                  ),
                ),
                const SizedBox(height: 18),
                const Divider(color: AarogyaColors.border),
                const SizedBox(height: 12),
                _row('Reference No.', transaction.referenceCode),
                _row('Date', formatReadableDate(transaction.date)),
                _row('Patient', transaction.patientName),
                _row('Doctor', transaction.doctorName),
                _row('Hospital', transaction.hospital),
                _row('Payment Method', transaction.method.label),
                const Divider(height: 22, color: AarogyaColors.border),
                _row('Consultation Fee', 'NPR ${transaction.consultationFee}'),
                _row('Platform / Booking Fee', 'NPR ${transaction.bookingFee}'),
                if (transaction.discount > 0)
                  _row('Discount', '- NPR ${transaction.discount}'),
                _row('Total Amount', 'NPR ${transaction.formattedTotal}', bold: true),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Receipt ${transaction.referenceCode} prepared for sharing/download',
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.download_outlined, size: 20),
              label: const Text('Save Receipt Copy'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AarogyaColors.teal,
                side: const BorderSide(color: AarogyaColors.teal),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 13.5, color: AarogyaColors.grey),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: bold ? 15 : 14,
                fontWeight: bold ? FontWeight.bold : FontWeight.w600,
                color: AarogyaColors.dark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentStatusPill extends StatelessWidget {
  final PaymentStatus status;

  const _PaymentStatusPill({required this.status});

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg) = switch (status) {
      PaymentStatus.paid => (AarogyaColors.lightTeal, AarogyaColors.successText),
      PaymentStatus.payAtClinic => (AarogyaColors.lightBlue, AarogyaColors.blue),
      PaymentStatus.pending => (AarogyaColors.warningBg, AarogyaColors.warningText),
      PaymentStatus.refunded => (AarogyaColors.dangerBg, AarogyaColors.dangerText),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: fg,
        ),
      ),
    );
  }
}
