import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/body/book_appointment_screen.dart';
import 'package:aarogya/view/patient/doctor_chat_screen.dart';
import 'package:aarogya/view/patient/doctor_reviews_screen.dart';
import 'package:aarogya/view/patient/payments_screen.dart';
import 'package:aarogya/view/patient/queue_status_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'doctor_profile_screen.dart';

class AppointmentDetailScreen extends StatelessWidget {
  final String appointmentId;

  const AppointmentDetailScreen({
    super.key,
    required this.appointmentId,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateViewModel>(
      builder: (context, state, _) {
        final match = state.appointments.where((a) => a.id == appointmentId);
        if (match.isEmpty) {
          return Scaffold(
            backgroundColor: AarogyaColors.background,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              title: const Text('Appointment Details'),
            ),
            body: const Center(child: Text('Appointment not found')),
          );
        }

        final appointment = match.first;
        final doctor = state.getDoctorById(appointment.doctorId);
        final canCancel = appointment.status == AppointmentStatus.pending ||
            appointment.status == AppointmentStatus.confirmed;

        return Scaffold(
          backgroundColor: AarogyaColors.background,
          appBar: AppBar(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            title: const Text(
              'Appointment Details',
              style: TextStyle(
                color: AarogyaColors.dark,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            iconTheme: const IconThemeData(color: AarogyaColors.dark),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: aarogyaCardDecoration(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Booking #${appointment.id.toUpperCase()}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AarogyaColors.grey,
                            ),
                          ),
                          const Spacer(),
                          StatusBadge(status: appointment.status),
                        ],
                      ),
                      const SizedBox(height: 16),
                      InkWell(
                        onTap: doctor == null
                            ? null
                            : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  DoctorProfileScreen(doctor: doctor),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AarogyaColors.lightBlue,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Image.asset(
                                'assets/images/profile.png',
                                fit: BoxFit.contain,
                                errorBuilder: (_, _, _) => const Icon(
                                  Icons.person_outline,
                                  color: AarogyaColors.blue,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    appointment.doctorName,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AarogyaColors.dark,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    appointment.doctorSpecialty,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: AarogyaColors.teal,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    appointment.hospital,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: AarogyaColors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (doctor != null)
                              const Icon(
                                Icons.chevron_right,
                                color: AarogyaColors.grey,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: aarogyaCardDecoration(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Schedule & Visit Information',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _infoRow(
                        Icons.person_outline,
                        'Patient',
                        appointment.bookedForRelation != null
                            ? '${appointment.attendeeName} (${appointment.bookedForRelation})'
                            : appointment.attendeeName,
                      ),
                      const SizedBox(height: 12),
                      _infoRow(
                        Icons.calendar_today_outlined,
                        'Date',
                        formatReadableDate(appointment.date),
                      ),
                      const SizedBox(height: 12),
                      _infoRow(
                        Icons.access_time_outlined,
                        'Time Slot',
                        appointment.timeSlot,
                      ),
                      const SizedBox(height: 12),
                      _infoRow(
                        Icons.medical_information_outlined,
                        'Reason for Visit',
                        appointment.reasonForVisit,
                      ),
                      const SizedBox(height: 12),
                      _infoRow(
                        Icons.payments_outlined,
                        'Consultation Fee',
                        'NPR ${appointment.formattedFee} · ${appointment.paymentMethod.label} (${appointment.paymentStatus.label})',
                      ),
                      if (appointment.cancellationReason.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        _infoRow(
                          Icons.cancel_outlined,
                          'Cancellation Note',
                          appointment.cancellationReason,
                        ),
                      ],
                      if (appointment.doctorNotes.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        const Divider(color: AarogyaColors.border),
                        const SizedBox(height: 10),
                        const Text(
                          'Doctor Notes',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AarogyaColors.dark,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          appointment.doctorNotes,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AarogyaColors.grey,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Builder(
                  builder: (context) {
                    final txn = state.transactionForAppointment(appointment.id);
                    final hasQueue =
                        state.queueForAppointment(appointment.id) != null;
                    return Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        if (hasQueue && canCancel)
                          OutlinedButton.icon(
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
                            icon: const Icon(
                              Icons.confirmation_number_outlined,
                              size: 18,
                            ),
                            label: Text(
                              appointment.queueToken != null
                                  ? 'Queue (${appointment.queueToken})'
                                  : 'Live Queue',
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AarogyaColors.teal,
                              side: const BorderSide(color: AarogyaColors.teal),
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        if (txn != null)
                          OutlinedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      PaymentReceiptScreen(transaction: txn),
                                ),
                              );
                            },
                            icon: const Icon(
                              Icons.receipt_long_outlined,
                              size: 18,
                            ),
                            label: const Text('Payment Receipt'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AarogyaColors.blue,
                              side: const BorderSide(color: AarogyaColors.blue),
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        OutlinedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DoctorChatScreen(
                                  doctorId: appointment.doctorId,
                                  peerTitle: appointment.doctorName,
                                  peerSubtitle:
                                      '${appointment.doctorSpecialty} · ${appointment.hospital}',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.chat_bubble_outline, size: 18),
                          label: const Text('Message Doctor'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AarogyaColors.dark,
                            side: const BorderSide(color: AarogyaColors.border),
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 20),
                if (canCancel)
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: OutlinedButton(
                            onPressed: () async {
                              final reasonController = TextEditingController();
                              final confirmed = await showDialog<bool>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  title: const Text('Cancel Appointment?'),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text(
                                        'Are you sure you want to cancel this appointment?',
                                      ),
                                      const SizedBox(height: 12),
                                      TextField(
                                        controller: reasonController,
                                        decoration: const InputDecoration(
                                          labelText: 'Reason (optional)',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx, false),
                                      child: const Text('Keep'),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx, true),
                                      child: const Text(
                                        'Yes, Cancel',
                                        style: TextStyle(
                                          color: AarogyaColors.dangerText,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                              if (confirmed == true && context.mounted) {
                                state.cancelAppointment(
                                  appointment.id,
                                  reason: reasonController.text,
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Appointment cancelled'),
                                  ),
                                );
                              }
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: AarogyaColors.dangerText,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Cancel',
                              style: TextStyle(
                                color: AarogyaColors.dangerText,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (doctor != null) ...[
                        const SizedBox(width: 12),
                        Expanded(
                          child: SizedBox(
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BookAppointmentPage(
                                      doctor: doctor.toLegacyMap(),
                                      rescheduleAppointmentId: appointment.id,
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AarogyaColors.teal,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Reschedule',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  )
                else if (doctor != null)
                  Column(
                    children: [
                      if (appointment.status == AppointmentStatus.completed) ...[
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DoctorReviewsScreen(doctor: doctor),
                                ),
                              );
                            },
                            icon: const Icon(Icons.star_outline_rounded),
                            label: const Text(
                              'Rate & Review Doctor',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AarogyaColors.teal,
                              side: const BorderSide(color: AarogyaColors.teal),
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BookAppointmentPage(
                                  doctor: doctor.toLegacyMap(),
                                  isFollowUp: true,
                                ),
                              ),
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
                            'Book Follow-Up Appointment',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AarogyaColors.teal, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: AarogyaColors.grey,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AarogyaColors.dark,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
