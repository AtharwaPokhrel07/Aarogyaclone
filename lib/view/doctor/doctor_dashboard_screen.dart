import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/features/information_security/security_demo.dart';
import 'package:aarogya/model/app_role.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/view/shared/notifications_screen.dart';
import 'package:aarogya/view/shared/notifications_sheet.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'doctor_appointment_detail_screen.dart';
import 'doctor_appointments_view.dart';
import 'doctor_availability_view.dart';
import 'doctor_profile_view.dart';

class DoctorDashboardScreen extends StatefulWidget {
  final int initialIndex;

  const DoctorDashboardScreen({super.key, this.initialIndex = 0});

  @override
  State<DoctorDashboardScreen> createState() => _DoctorDashboardScreenState();
}

class _DoctorDashboardScreenState extends State<DoctorDashboardScreen> {
  late int _selectedIndex;
  int _appointmentsSegment = 0;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex.clamp(0, 3);
  }

  void _switchTab(int index, {int? appointmentsSegment}) {
    setState(() {
      _selectedIndex = index;
      if (appointmentsSegment != null) {
        _appointmentsSegment = appointmentsSegment;
      }
    });
  }

  Widget _buildHeader(AppStateViewModel state) {
    final unread = state.unreadCountFor(AppRole.doctor);

    return Row(
      children: [
        Image.asset(
          'assets/images/logo.png',
          width: 42,
          height: 42,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => const Icon(
            Icons.health_and_safety_outlined,
            color: AarogyaColors.teal,
            size: 34,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/images/aarogya.png',
                height: 24,
                fit: BoxFit.contain,
                alignment: Alignment.centerLeft,
                errorBuilder: (_, _, _) => const Text(
                  'Aarogya',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.blue,
                  ),
                ),
              ),
              const Text(
                'Doctor Portal',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: AarogyaColors.teal,
                ),
              ),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Material(
              color: Colors.white,
              shape: const CircleBorder(
                side: BorderSide(color: AarogyaColors.border),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () =>
                    showAarogyaNotificationsSheet(context, AppRole.doctor),
                customBorder: const CircleBorder(),
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: Color(0xFF43536A),
                    size: 24,
                  ),
                ),
              ),
            ),
            if (unread > 0)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 16,
                  height: 16,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AarogyaColors.teal,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$unread',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 10),
        Material(
          color: Colors.white,
          shape: const CircleBorder(
            side: BorderSide(color: AarogyaColors.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => _switchTab(3),
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: 40,
              height: 40,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Image.asset(
                  'assets/images/profile.png',
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.person_outline,
                    color: Color(0xFF43536A),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _kpiCard({
    required String value,
    required String label,
    required IconData icon,
    required Color fg,
    required Color bg,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: aarogyaCardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: fg, size: 20),
              ),
              const SizedBox(height: 10),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AarogyaColors.dark,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: AarogyaColors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDoctorHomeTab(AppStateViewModel state) {
    final doc = state.currentDoctorProfile;
    final appointments = state.currentDoctorAppointments;
    final pending = appointments
        .where((a) => a.status == AppointmentStatus.pending)
        .toList();
    final confirmed = appointments
        .where((a) => a.status == AppointmentStatus.confirmed)
        .toList();
    final completed = appointments
        .where((a) => a.status == AppointmentStatus.completed)
        .toList();
    final cancelled = appointments
        .where(
          (a) =>
              a.status == AppointmentStatus.cancelled ||
              a.status == AppointmentStatus.declined,
        )
        .toList();
    final todayDate = DateUtils.dateOnly(DateTime.now());
    final todayCount = appointments
        .where((a) => DateUtils.dateOnly(a.date) == todayDate)
        .length;
    final openSlotsCount = doc == null
        ? 0
        : [
            ...doc.morningSlots,
            ...doc.afternoonSlots,
          ].where((s) => !doc.unavailableSlots.contains(s)).length;
    final nextConsultation = confirmed.isNotEmpty ? confirmed.first : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(state),
          const SizedBox(height: 22),
          Text(
            doc?.name ?? state.currentUser?.greetingName ?? 'Dr. Sandeep Kunwar',
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            doc != null
                ? '${doc.specialty} · ${doc.hospital}'
                : 'Manage your clinical schedule & patient visits',
            style: const TextStyle(
              fontSize: 14.5,
              color: AarogyaColors.grey,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _kpiCard(
                value: '${pending.length}',
                label: 'Requests',
                icon: Icons.pending_actions_outlined,
                fg: AarogyaColors.warningText,
                bg: AarogyaColors.warningBg,
                onTap: () => _switchTab(1, appointmentsSegment: 0),
              ),
              const SizedBox(width: 10),
              _kpiCard(
                value: '${confirmed.length}',
                label: 'Upcoming',
                icon: Icons.event_available_outlined,
                fg: AarogyaColors.teal,
                bg: AarogyaColors.lightTeal,
                onTap: () => _switchTab(1, appointmentsSegment: 1),
              ),
              const SizedBox(width: 10),
              _kpiCard(
                value: '${completed.length}',
                label: 'Completed',
                icon: Icons.check_circle_outline,
                fg: AarogyaColors.blue,
                bg: AarogyaColors.lightBlue,
                onTap: () => _switchTab(1, appointmentsSegment: 2),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: aarogyaCardDecoration(),
            child: Row(
              children: [
                _inlineStat('Today', '$todayCount', AarogyaColors.teal),
                _vDivider(),
                _inlineStat('Cancelled', '${cancelled.length}',
                    AarogyaColors.dangerText),
                _vDivider(),
                _inlineStat('Open Slots', '$openSlotsCount', AarogyaColors.blue),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (doc != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: aarogyaCardDecoration(),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AarogyaColors.lightBlue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.calendar_month_outlined,
                      color: AarogyaColors.blue,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Schedule Overview',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AarogyaColors.dark,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${doc.workingHoursLabel} · ${doc.availableWeekdays.length} working days/wk',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AarogyaColors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () => _switchTab(2),
                    child: const Text(
                      'Edit',
                      style: TextStyle(
                        color: AarogyaColors.teal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Next Scheduled Patient',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                    ),
                    if (nextConsultation != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AarogyaColors.lightTeal,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          relativeDayBadge(nextConsultation.date),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AarogyaColors.successText,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                if (nextConsultation == null)
                  const Text(
                    'No upcoming confirmed consultations yet. Review pending requests below.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AarogyaColors.grey,
                    ),
                  )
                else ...[
                  Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: AarogyaColors.lightBlue,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.person_outline,
                          color: AarogyaColors.blue,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              nextConsultation.patientName,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: AarogyaColors.dark,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${nextConsultation.patientAge} · Blood ${nextConsultation.patientBloodGroup}',
                              style: const TextStyle(
                                fontSize: 13.5,
                                color: AarogyaColors.grey,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              nextConsultation.reasonForVisit,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AarogyaColors.teal,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Divider(height: 1, color: AarogyaColors.border),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${formatReadableDate(nextConsultation.date)} · ${nextConsultation.timeSlot}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AarogyaColors.dark,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DoctorAppointmentDetailScreen(
                                appointmentId: nextConsultation.id,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AarogyaColors.teal,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text('Patient Info'),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Pending Appointment Requests',
                  style: TextStyle(
                    fontSize: 17.5,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => _switchTab(1, appointmentsSegment: 0),
                child: const Text(
                  'See All',
                  style: TextStyle(
                    color: AarogyaColors.blue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (pending.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: aarogyaCardDecoration(),
              child: const Text(
                'All caught up! No pending requests right now.',
                style: TextStyle(color: AarogyaColors.grey),
              ),
            )
          else
            ...pending.take(2).map(
                  (apt) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: aarogyaCardDecoration(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            apt.patientName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                        ),
                        Text(
                          '${formatReadableDate(apt.date)} · ${apt.timeSlot}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AarogyaColors.blue,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      apt.reasonForVisit,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: AarogyaColors.grey,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              state.declineAppointment(apt.id);
                              ScaffoldMessenger.of(context).showSnackBar(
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
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Decline',
                              style: TextStyle(
                                color: AarogyaColors.dangerText,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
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
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text('Accept'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 10),
          const Text(
            'Practice Management',
            style: TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _practiceCard(
                icon: Icons.schedule_outlined,
                title: 'Manage\nAvailability',
                fg: AarogyaColors.blue,
                bg: AarogyaColors.lightBlue,
                onTap: () => _switchTab(2),
              ),
              const SizedBox(width: 12),
              _practiceCard(
                icon: Icons.badge_outlined,
                title: 'Professional\nProfile',
                fg: AarogyaColors.teal,
                bg: AarogyaColors.lightTeal,
                onTap: () => _switchTab(3),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _practiceCard(
                icon: Icons.verified_user_outlined,
                title: 'Authorized\nRecords',
                fg: AarogyaColors.teal,
                bg: AarogyaColors.lightTeal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SecurityDemoScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(width: 12),
              _practiceCard(
                icon: Icons.notifications_active_outlined,
                title: 'Clinic\nAlerts',
                fg: AarogyaColors.blue,
                bg: AarogyaColors.lightBlue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const NotificationsScreen(role: AppRole.doctor),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _inlineStat(String label, String value, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              color: AarogyaColors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _vDivider() {
    return Container(width: 1, height: 28, color: AarogyaColors.border);
  }

  Widget _practiceCard({
    required IconData icon,
    required String title,
    required Color fg,
    required Color bg,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: aarogyaCardDecoration(),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: fg),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AarogyaColors.dark,
                    height: 1.25,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      body: SafeArea(
        child: switch (_selectedIndex) {
          0 => _buildDoctorHomeTab(state),
          1 => DoctorAppointmentsView(initialSegment: _appointmentsSegment),
          2 => const DoctorAvailabilityView(),
          _ => DoctorProfileView(onSwitchTab: (i) => _switchTab(i)),
        },
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AarogyaColors.border)),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => _switchTab(index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: AarogyaColors.teal,
          unselectedItemColor: AarogyaColors.mutedIcon,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          iconSize: 25,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.event_note_outlined),
              label: 'Appointments',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.schedule_outlined),
              label: 'Schedule',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
