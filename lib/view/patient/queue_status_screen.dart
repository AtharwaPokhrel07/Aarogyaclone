import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/body/doctor_search_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class QueueStatusScreen extends StatefulWidget {
  final String? initialAppointmentId;

  const QueueStatusScreen({super.key, this.initialAppointmentId});

  @override
  State<QueueStatusScreen> createState() => _QueueStatusScreenState();
}

class _QueueStatusScreenState extends State<QueueStatusScreen> {
  String? _selectedAppointmentId;

  @override
  void initState() {
    super.initState();
    _selectedAppointmentId = widget.initialAppointmentId;
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();
    final queues = state.queues;

    QueueStatusModel? activeQueue;
    if (queues.isNotEmpty) {
      if (_selectedAppointmentId != null) {
        final match = queues
            .where((q) => q.appointmentId == _selectedAppointmentId);
        activeQueue = match.isNotEmpty ? match.first : queues.first;
      } else {
        activeQueue = queues.first;
      }
    }

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Live Queue Status',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      body: activeQueue == null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        color: AarogyaColors.lightBlue,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.confirmation_number_outlined,
                        size: 34,
                        color: AarogyaColors.blue,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'No Active Queue Tokens',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AarogyaColors.dark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Book an appointment to receive a live digital OPD queue token.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AarogyaColors.grey),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FindDoctorPage(),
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
                      child: const Text('Find a Doctor'),
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (queues.length > 1) ...[
                  SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: queues.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final q = queues[index];
                        final selected =
                            q.appointmentId == activeQueue!.appointmentId;
                        return ChoiceChip(
                          label: Text('${q.yourTokenLabel} · ${q.doctorName}'),
                          selected: selected,
                          selectedColor: AarogyaColors.blue,
                          backgroundColor: Colors.white,
                          side: BorderSide(
                            color: selected
                                ? AarogyaColors.blue
                                : AarogyaColors.border,
                          ),
                          labelStyle: TextStyle(
                            color: selected ? Colors.white : AarogyaColors.grey,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                          onSelected: (_) => setState(
                            () => _selectedAppointmentId = q.appointmentId,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: aarogyaCardDecoration(),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: activeQueue.patientsAhead == 0
                              ? AarogyaColors.lightTeal
                              : AarogyaColors.lightBlue,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          activeQueue.statusStage,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.bold,
                            color: activeQueue.patientsAhead == 0
                                ? AarogyaColors.successText
                                : AarogyaColors.blue,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Your Queue Number',
                        style: TextStyle(
                          fontSize: 14,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        activeQueue.yourTokenLabel,
                        style: const TextStyle(
                          fontSize: 44,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _statBox(
                            'Now Serving',
                            activeQueue.currentServingLabel,
                            AarogyaColors.teal,
                            AarogyaColors.lightTeal,
                          ),
                          const SizedBox(width: 10),
                          _statBox(
                            'Ahead of You',
                            '${activeQueue.patientsAhead}',
                            AarogyaColors.blue,
                            AarogyaColors.lightBlue,
                          ),
                          const SizedBox(width: 10),
                          _statBox(
                            'Est. Wait',
                            activeQueue.estimatedWaitMinutes == 0
                                ? 'Now'
                                : '~${activeQueue.estimatedWaitMinutes}m',
                            AarogyaColors.warningText,
                            AarogyaColors.warningBg,
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          const Text(
                            'Queue Progress',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${(activeQueue.progress * 100).round()}%',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.teal,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: activeQueue.progress,
                          minHeight: 10,
                          backgroundColor: AarogyaColors.background,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AarogyaColors.teal,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        height: 46,
                        child: OutlinedButton.icon(
                          onPressed: activeQueue.patientsAhead == 0
                              ? null
                              : () {
                                  state.advanceDemoQueue(
                                    activeQueue!.appointmentId,
                                  );
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Queue status refreshed'),
                                    ),
                                  );
                                },
                          icon: const Icon(Icons.refresh_rounded, size: 19),
                          label: Text(
                            activeQueue.patientsAhead == 0
                                ? 'Please Proceed to ${activeQueue.roomNumber}'
                                : 'Refresh Live Queue Status',
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AarogyaColors.blue,
                            side: const BorderSide(color: AarogyaColors.blue),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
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
                        'OPD Consultation Details',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _detailRow('Doctor', activeQueue.doctorName),
                      _detailRow('Hospital', activeQueue.hospital),
                      _detailRow('Department', activeQueue.department),
                      _detailRow('Consultation Room', activeQueue.roomNumber),
                      _detailRow('Check-In Time', activeQueue.checkInTimeLabel),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  decoration: aarogyaCardDecoration(),
                  child: Material(
                    color: Colors.transparent,
                    child: SwitchListTile(
                      value: activeQueue.notifyWhenNear,
                      activeThumbColor: AarogyaColors.teal,
                      secondary: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: AarogyaColors.lightTeal,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.notifications_active_outlined,
                          color: AarogyaColors.teal,
                          size: 20,
                        ),
                      ),
                      title: const Text(
                        'Queue Turn Alerts',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Notify me when 2 patients remain ahead of my token',
                        style: TextStyle(fontSize: 12, color: AarogyaColors.grey),
                      ),
                      onChanged: (val) => state.toggleQueueNotification(
                        activeQueue!.appointmentId,
                        val,
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _statBox(String label, String value, Color fg, Color bg) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: fg,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11.5,
                color: AarogyaColors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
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
