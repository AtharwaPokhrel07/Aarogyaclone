import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/features/information_security/security_demo.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/patient/doctor_chat_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class DoctorAppointmentDetailScreen extends StatelessWidget {
  final String appointmentId;

  const DoctorAppointmentDetailScreen({
    super.key,
    required this.appointmentId,
  });

  void _showCompleteDialog(BuildContext context, AppointmentModel apt) {
    final notesController = TextEditingController(text: apt.doctorNotes);
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Complete Consultation',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: TextField(
          controller: notesController,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Clinical Notes / Follow-up Advice',
            hintText: 'Enter brief summary or recommendations...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<AppStateViewModel>().completeAppointment(
                apt.id,
                notes: notesController.text,
              );
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Appointment marked as completed'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AarogyaColors.teal,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            child: const Text('Save & Complete'),
          ),
        ],
      ),
    );
  }

  void _showDeclineDialog(BuildContext context, AppointmentModel apt) {
    final reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Decline Appointment Request',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: TextField(
          controller: reasonController,
          maxLines: 2,
          decoration: const InputDecoration(
            labelText: 'Reason (optional)',
            hintText: 'e.g. Emergency surgery scheduled',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<AppStateViewModel>().declineAppointment(
                apt.id,
                reason: reasonController.text.trim().isEmpty
                    ? null
                    : reasonController.text.trim(),
              );
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Appointment request declined')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AarogyaColors.dangerText,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            child: const Text('Decline'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateViewModel>(
      builder: (context, state, _) {
        final matches = state.appointments.where((a) => a.id == appointmentId);
        if (matches.isEmpty) {
          return Scaffold(
            backgroundColor: AarogyaColors.background,
            appBar: AppBar(title: const Text('Patient Appointment')),
            body: const Center(child: Text('Appointment not found')),
          );
        }

        final apt = matches.first;
        return Scaffold(
          backgroundColor: AarogyaColors.background,
          appBar: AppBar(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            title: const Text(
              'Patient Consultation',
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
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: AarogyaColors.lightTeal,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.person_outline,
                              color: AarogyaColors.teal,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  apt.patientName,
                                  style: const TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.bold,
                                    color: AarogyaColors.dark,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${apt.patientAge} · Blood Group ${apt.patientBloodGroup}',
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    color: AarogyaColors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          StatusBadge(status: apt.status),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Divider(height: 1, color: AarogyaColors.border),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(
                            Icons.phone_outlined,
                            size: 18,
                            color: AarogyaColors.blue,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            apt.patientPhone,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AarogyaColors.dark,
                            ),
                          ),
                        ],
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
                        'Appointment Summary',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _row(
                        Icons.calendar_today_outlined,
                        'Date',
                        formatReadableDate(apt.date),
                      ),
                      const SizedBox(height: 12),
                      _row(
                        Icons.access_time_outlined,
                        'Time Slot',
                        apt.timeSlot,
                      ),
                      const SizedBox(height: 12),
                      _row(
                        Icons.local_hospital_outlined,
                        'Hospital',
                        apt.hospital,
                      ),
                      const SizedBox(height: 12),
                      _row(
                        Icons.payments_outlined,
                        'Consultation Fee',
                        'NPR ${apt.formattedFee} (${apt.paymentMethod.label})',
                      ),
                      if (apt.queueToken != null) ...[
                        const SizedBox(height: 12),
                        _row(
                          Icons.confirmation_number_outlined,
                          'Queue Token',
                          apt.queueToken!,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DoctorChatScreen(
                                doctorId: apt.doctorId,
                                peerTitle: apt.patientName,
                                peerSubtitle:
                                    '${apt.patientAge} · ${apt.reasonForVisit}',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.chat_bubble_outline,
                          size: 18,
                          color: AarogyaColors.blue,
                        ),
                        label: const Text(
                          'Message Patient',
                          style: TextStyle(
                            color: AarogyaColors.blue,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: AarogyaColors.border),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SecurityDemoScreen(
                                targetPatientId: apt.patientId,
                                targetPatientName: apt.patientName,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.verified_user_outlined,
                          size: 18,
                          color: AarogyaColors.teal,
                        ),
                        label: const Text(
                          'Patient Records',
                          style: TextStyle(
                            color: AarogyaColors.teal,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: AarogyaColors.border),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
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
                        'Chief Complaint / Reason for Visit',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        apt.reasonForVisit,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AarogyaColors.grey,
                          height: 1.5,
                        ),
                      ),
                      if (apt.doctorNotes.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        const Divider(height: 1, color: AarogyaColors.border),
                        const SizedBox(height: 12),
                        const Text(
                          'Doctor Clinical Notes',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AarogyaColors.dark,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          apt.doctorNotes,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AarogyaColors.dark,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                if (apt.status == AppointmentStatus.pending)
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: OutlinedButton(
                            onPressed: () => _showDeclineDialog(context, apt),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: AarogyaColors.dangerText,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Decline',
                              style: TextStyle(
                                color: AarogyaColors.dangerText,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () {
                              state.acceptAppointment(apt.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Appointment confirmed'),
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
                              'Accept Request',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                else if (apt.status == AppointmentStatus.confirmed)
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () => _showCompleteDialog(context, apt),
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text(
                        'Mark Consultation Completed',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AarogyaColors.blue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _row(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 19, color: AarogyaColors.teal),
        const SizedBox(width: 10),
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AarogyaColors.grey,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AarogyaColors.dark,
            ),
          ),
        ),
      ],
    );
  }
}
