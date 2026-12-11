import 'package:flutter/material.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/body/home_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'payments_screen.dart';
import 'queue_status_screen.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final AppointmentModel appointment;
  final PaymentTransactionModel? transaction;

  const BookingConfirmationScreen({
    super.key,
    required this.appointment,
    this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text(
          'Booking Confirmed',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: aarogyaCardDecoration(),
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: AarogyaColors.lightTeal,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle_rounded,
                    color: AarogyaColors.teal,
                    size: 42,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Appointment Submitted',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Your consultation request with ${appointment.doctorName} has been recorded.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AarogyaColors.grey,
                    height: 1.45,
                  ),
                ),
                if (appointment.queueToken != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AarogyaColors.lightBlue,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AarogyaColors.blue.withAlpha(70),
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Digital Queue Token',
                          style: TextStyle(
                            fontSize: 12,
                            color: AarogyaColors.grey,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          appointment.queueToken!,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AarogyaColors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Booking & Payment Details',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 14),
                _row('Booking ID', appointment.id.toUpperCase()),
                _row('Patient', appointment.attendeeName),
                _row('Doctor', appointment.doctorName),
                _row('Hospital', appointment.hospital),
                _row('Date', formatReadableDate(appointment.date)),
                _row('Time Slot', appointment.timeSlot),
                const Divider(height: 20, color: AarogyaColors.border),
                _row('Payment Method', appointment.paymentMethod.label),
                _row('Payment Status', appointment.paymentStatus.label),
                _row('Total Fee', 'NPR ${appointment.formattedFee}'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 46,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QueueStatusScreen(
                            initialAppointmentId: appointment.id,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.confirmation_number_outlined, size: 18),
                    label: const Text('Queue Status'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AarogyaColors.teal,
                      side: const BorderSide(color: AarogyaColors.teal),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
              if (transaction != null) ...[
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PaymentReceiptScreen(
                              transaction: transaction!,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.receipt_long_outlined, size: 18),
                      label: const Text('View Receipt'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AarogyaColors.blue,
                        side: const BorderSide(color: AarogyaColors.blue),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (_) => const HomePage(initialIndex: 1),
                  ),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AarogyaColors.blue,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Go to My Appointments',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const HomePage(initialIndex: 0)),
                (route) => false,
              );
            },
            child: const Text(
              'Back to Home',
              style: TextStyle(
                color: AarogyaColors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 115,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13.5, color: AarogyaColors.grey),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AarogyaColors.dark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
