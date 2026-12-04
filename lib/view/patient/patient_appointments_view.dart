import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/body/doctor_search_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'appointment_detail_screen.dart';

class PatientAppointmentsView extends StatefulWidget {
  const PatientAppointmentsView({super.key});

  @override
  State<PatientAppointmentsView> createState() =>
      _PatientAppointmentsViewState();
}

class _PatientAppointmentsViewState extends State<PatientAppointmentsView> {
  String _selectedFilter = 'All';

  static const List<String> _filters = [
    'All',
    'Upcoming',
    'Pending',
    'Completed',
    'Cancelled',
  ];

  bool _matchesFilter(AppointmentModel apt) {
    return switch (_selectedFilter) {
      'Upcoming' => apt.status == AppointmentStatus.confirmed,
      'Pending' => apt.status == AppointmentStatus.pending,
      'Completed' => apt.status == AppointmentStatus.completed,
      'Cancelled' => apt.status == AppointmentStatus.cancelled ||
          apt.status == AppointmentStatus.declined,
      _ => true,
    };
  }

  @override
  Widget build(BuildContext context) {
    final appointments = context
        .watch<AppStateViewModel>()
        .currentPatientAppointments
        .where(_matchesFilter)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Appointments',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AarogyaColors.dark,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Track status and manage visits',
                      style: TextStyle(
                        fontSize: 14,
                        color: AarogyaColors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const FindDoctorPage()),
                  );
                },
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Book'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AarogyaColors.teal,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _filters.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final filter = _filters[index];
              final selected = _selectedFilter == filter;
              return ChoiceChip(
                label: Text(filter),
                selected: selected,
                selectedColor: AarogyaColors.blue,
                backgroundColor: Colors.white,
                side: BorderSide(
                  color: selected ? AarogyaColors.blue : AarogyaColors.border,
                ),
                labelStyle: TextStyle(
                  color: selected ? Colors.white : AarogyaColors.grey,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
                onSelected: (_) => setState(() => _selectedFilter = filter),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: appointments.isEmpty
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
                            Icons.calendar_today_outlined,
                            color: AarogyaColors.blue,
                            size: 32,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'No appointments here',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AarogyaColors.dark,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Book a consultation with a verified doctor anytime.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: AarogyaColors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  itemCount: appointments.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final apt = appointments[index];
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                AppointmentDetailScreen(appointmentId: apt.id),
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
                                    apt.doctorName,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: AarogyaColors.dark,
                                    ),
                                  ),
                                ),
                                StatusBadge(status: apt.status),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${apt.doctorSpecialty} · ${apt.hospital}',
                              style: const TextStyle(
                                fontSize: 13,
                                color: AarogyaColors.grey,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Divider(height: 1, color: AarogyaColors.border),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(
                                  Icons.calendar_today_outlined,
                                  size: 16,
                                  color: AarogyaColors.teal,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  formatReadableDate(apt.date),
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AarogyaColors.dark,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                const Icon(
                                  Icons.access_time_outlined,
                                  size: 16,
                                  color: AarogyaColors.blue,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  apt.timeSlot,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AarogyaColors.dark,
                                  ),
                                ),
                                const Spacer(),
                                const Text(
                                  'Details',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AarogyaColors.blue,
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right,
                                  size: 18,
                                  color: AarogyaColors.blue,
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
    );
  }
}
