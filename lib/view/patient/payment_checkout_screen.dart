import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'booking_confirmation_screen.dart';

class PaymentCheckoutScreen extends StatefulWidget {
  final DoctorModel doctor;
  final DateTime selectedDate;
  final String selectedTime;
  final String hospital;
  final String reasonForVisit;
  final String? bookedForName;
  final String? bookedForRelation;

  const PaymentCheckoutScreen({
    super.key,
    required this.doctor,
    required this.selectedDate,
    required this.selectedTime,
    required this.hospital,
    required this.reasonForVisit,
    this.bookedForName,
    this.bookedForRelation,
  });

  @override
  State<PaymentCheckoutScreen> createState() => _PaymentCheckoutScreenState();
}

class _PaymentCheckoutScreenState extends State<PaymentCheckoutScreen> {
  PaymentMethod _selectedMethod = PaymentMethod.cash;
  bool _isProcessing = false;

  Future<void> _completeBooking() async {
    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;

    final state = context.read<AppStateViewModel>();
    final appointment = state.bookAppointment(
      doctor: widget.doctor,
      date: widget.selectedDate,
      timeSlot: widget.selectedTime,
      reasonForVisit: widget.reasonForVisit,
      bookedForName: widget.bookedForName,
      bookedForRelation: widget.bookedForRelation,
      paymentMethod: _selectedMethod,
      hospitalOverride: widget.hospital,
    );

    final transaction = state.transactionForAppointment(appointment.id);

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => BookingConfirmationScreen(
          appointment: appointment,
          transaction: transaction,
        ),
      ),
    );
  }

  IconData _methodIcon(PaymentMethod method) {
    return switch (method) {
      PaymentMethod.cash => Icons.payments_outlined,
      PaymentMethod.esewa => Icons.account_balance_wallet_outlined,
      PaymentMethod.khalti => Icons.wallet_outlined,
      PaymentMethod.fonepay => Icons.qr_code_2_rounded,
      PaymentMethod.card => Icons.credit_card_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    final userName =
        context.read<AppStateViewModel>().currentUser?.fullName ?? 'Patient';
    final patientDisplay = widget.bookedForName != null
        ? '${widget.bookedForName} (${widget.bookedForRelation ?? 'Family'})'
        : '$userName (Self)';

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Payment & Confirmation',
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
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Appointment Summary',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 14),
                _summaryRow('Doctor', widget.doctor.name),
                _summaryRow('Specialty', widget.doctor.specialty),
                _summaryRow('Hospital', widget.hospital),
                _summaryRow('Patient', patientDisplay),
                _summaryRow('Date', formatReadableDate(widget.selectedDate)),
                _summaryRow('Time Slot', widget.selectedTime),
                if (widget.reasonForVisit.trim().isNotEmpty)
                  _summaryRow('Visit Reason', widget.reasonForVisit.trim()),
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
                  'Select Payment Method',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Choose cash at reception or a digital checkout option',
                  style: TextStyle(fontSize: 12.5, color: AarogyaColors.grey),
                ),
                const SizedBox(height: 14),
                ...PaymentMethod.values.map((method) {
                  final selected = _selectedMethod == method;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: () => setState(() => _selectedMethod = method),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: selected
                              ? AarogyaColors.lightBlue
                              : AarogyaColors.background,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: selected
                                ? AarogyaColors.blue
                                : AarogyaColors.border,
                            width: selected ? 1.5 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: Icon(
                                _methodIcon(method),
                                color: selected
                                    ? AarogyaColors.blue
                                    : AarogyaColors.teal,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    method.label,
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.bold,
                                      color: AarogyaColors.dark,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    method.subtitle,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AarogyaColors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              selected
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              color: selected
                                  ? AarogyaColors.blue
                                  : AarogyaColors.mutedIcon,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                if (_selectedMethod.isDigital)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AarogyaColors.lightTeal,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 18,
                          color: AarogyaColors.successText,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Frontend checkout preview: No real money is charged. Payment gateway SDK connects here in production.',
                            style: TextStyle(
                              fontSize: 12,
                              color: AarogyaColors.successText,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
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
                  'Consultation Fee Breakdown',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 12),
                _feeRow('Doctor Consultation Fee', 'NPR ${widget.doctor.formattedFee}'),
                _feeRow('Aarogya Booking Fee', 'NPR 0'),
                _feeRow('Digital Queue Token', 'Included'),
                const Divider(height: 20, color: AarogyaColors.border),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Total Payable',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                    ),
                    Text(
                      'NPR ${widget.doctor.formattedFee}',
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: AarogyaColors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AarogyaColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _isProcessing ? null : _completeBooking,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AarogyaColors.blue,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: _isProcessing
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        _selectedMethod.isDigital
                            ? 'Confirm & Pay NPR ${widget.doctor.formattedFee}'
                            : 'Confirm Booking (Pay at Clinic)',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 105,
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

  Widget _feeRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, color: AarogyaColors.grey),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AarogyaColors.dark,
            ),
          ),
        ],
      ),
    );
  }
}
