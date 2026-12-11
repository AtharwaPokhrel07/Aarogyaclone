import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'doctor_appointment_detail_screen.dart';

class DoctorAppointmentsView extends StatefulWidget {
  final int initialSegment;

  const DoctorAppointmentsView({super.key, this.initialSegment = 0});

  @override
  State<DoctorAppointmentsView> createState() => _DoctorAppointmentsViewState();
}

class _DoctorAppointmentsViewState extends State<DoctorAppointmentsView> {
  late int _segmentIndex;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _quickFilter = 'All';

  @override
  void initState() {
    super.initState();
    _segmentIndex = widget.initialSegment.clamp(0, 2);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant DoctorAppointmentsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialSegment != widget.initialSegment) {
      _segmentIndex = widget.initialSegment.clamp(0, 2);
    }
  }

  Widget _segmentButton(int index, String label, int count) {
    final selected = _segmentIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() {
          _segmentIndex = index;
          _quickFilter = 'All';
        }),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: selected ? AarogyaColors.teal : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '$label ($count)',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : AarogyaColors.grey,
            ),
          ),
        ),
      ),
    );
  }

  List<String> get _availableQuickFilters {
    if (_segmentIndex == 2) {
      return const ['All', 'Completed', 'Cancelled', 'Declined'];
    }
    return const ['All', 'Today', 'Upcoming Days'];
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();
    final all = state.currentDoctorAppointments;

    final pending =
        all.where((a) => a.status == AppointmentStatus.pending).toList();
    final upcoming =
        all.where((a) => a.status == AppointmentStatus.confirmed).toList();
    final history = all
        .where(
          (a) =>
              a.status == AppointmentStatus.completed ||
              a.status == AppointmentStatus.cancelled ||
              a.status == AppointmentStatus.declined,
        )
        .toList();

    final baseList = switch (_segmentIndex) {
      0 => pending,
      1 => upcoming,
      _ => history,
    };

    final todayDate = DateUtils.dateOnly(DateTime.now());
    final q = _searchQuery.trim().toLowerCase();
    final activeList = baseList.where((apt) {
      if (q.isNotEmpty) {
        final match = apt.patientName.toLowerCase().contains(q) ||
            apt.reasonForVisit.toLowerCase().contains(q) ||
            apt.timeSlot.toLowerCase().contains(q);
        if (!match) return false;
      }
      return switch (_quickFilter) {
        'Today' => DateUtils.dateOnly(apt.date) == todayDate,
        'Upcoming Days' => DateUtils.dateOnly(apt.date).isAfter(todayDate),
        'Completed' => apt.status == AppointmentStatus.completed,
        'Cancelled' => apt.status == AppointmentStatus.cancelled,
        'Declined' => apt.status == AppointmentStatus.declined,
        _ => true,
      };
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Patient Appointments',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AarogyaColors.dark,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Review incoming requests and upcoming consultations',
                style: TextStyle(fontSize: 14, color: AarogyaColors.grey),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: aarogyaCardDecoration(radius: 15),
            child: Row(
              children: [
                _segmentButton(0, 'Requests', pending.length),
                _segmentButton(1, 'Upcoming', upcoming.length),
                _segmentButton(2, 'History', history.length),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            height: 44,
            decoration: aarogyaCardDecoration(radius: 12),
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: 'Search patient name or visit reason...',
                hintStyle: const TextStyle(
                  color: AarogyaColors.grey,
                  fontSize: 13.5,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: AarogyaColors.mutedIcon,
                  size: 20,
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.close,
                          size: 18,
                          color: AarogyaColors.grey,
                        ),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 11),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 36,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: _availableQuickFilters.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final f = _availableQuickFilters[index];
              final selected = _quickFilter == f;
              return ChoiceChip(
                label: Text(
                  f,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.white : AarogyaColors.dark,
                  ),
                ),
                selected: selected,
                selectedColor: AarogyaColors.blue,
                backgroundColor: Colors.white,
                side: BorderSide(
                  color: selected ? AarogyaColors.blue : AarogyaColors.border,
                ),
                showCheckmark: false,
                onSelected: (_) => setState(() => _quickFilter = f),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: activeList.isEmpty
              ? Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AarogyaColors.lightTeal,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(
                    Icons.event_available_outlined,
                    color: AarogyaColors.teal,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'No appointments in this tab',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
              ],
            ),
          )
              : ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            itemCount: activeList.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final apt = activeList[index];
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DoctorAppointmentDetailScreen(
                        appointmentId: apt.id,
                      ),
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
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: AarogyaColors.lightBlue,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.person_outline,
                              color: AarogyaColors.blue,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  apt.patientName,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AarogyaColors.dark,
                                  ),
                                ),
                                Text(
                                  '${apt.patientAge} · Blood ${apt.patientBloodGroup}',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: AarogyaColors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          StatusBadge(status: apt.status),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        apt.reasonForVisit,
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 15,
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
                            size: 15,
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
                        ],
                      ),
                      if (apt.status == AppointmentStatus.pending) ...[
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  state.declineAppointment(apt.id);
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text('Request declined'),
                                    ),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                    color: AarogyaColors.dangerText,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(10),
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
                            const SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  state.acceptAppointment(apt.id);
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content:
                                      Text('Appointment confirmed'),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AarogyaColors.teal,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  'Accept',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ] else if (apt.status ==
                          AppointmentStatus.confirmed) ...[
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            onPressed: () {
                              state.completeAppointment(apt.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Consultation marked completed',
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(
                              Icons.check_circle_outline,
                              size: 18,
                              color: AarogyaColors.blue,
                            ),
                            label: const Text(
                              'Mark Completed',
                              style: TextStyle(
                                color: AarogyaColors.blue,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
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
