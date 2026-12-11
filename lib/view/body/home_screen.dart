
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/app_role.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/patient/appointment_detail_screen.dart';
import 'package:aarogya/view/patient/family_management_screen.dart';
import 'package:aarogya/view/patient/find_hospitals_screen.dart';
import 'package:aarogya/view/patient/medical_records_view.dart';
import 'package:aarogya/view/patient/medication_reminders_screen.dart';
import 'package:aarogya/view/patient/patient_appointments_view.dart';
import 'package:aarogya/view/patient/patient_profile_view.dart';
import 'package:aarogya/view/patient/payments_screen.dart';
import 'package:aarogya/view/patient/queue_status_screen.dart';
import 'package:aarogya/view/patient/wellness/health_wellness_hub_screen.dart';
import 'package:aarogya/view/patient/wellness/symptom_guidance_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/view/shared/notifications_sheet.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'doctor_search_screen.dart';

class HomePage extends StatefulWidget {
  final int initialIndex;

  const HomePage({super.key, this.initialIndex = 0});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const Color background = Color(0xFFF5F7F9);
  static const Color blue = Color(0xFF2196E5);
  static const Color teal = Color(0xFF2DB7AB);
  static const Color dark = Color(0xFF141D30);
  static const Color grey = Color(0xFF687C98);
  static const Color border = Color(0xFFDCE4EE);
  static const Color lightBlue = Color(0xFFEDF4FD);
  static const Color lightTeal = Color(0xFFEAFBF7);

  late int selectedIndex;
  int _recordsSubTab = 0;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex.clamp(0, 3);
  }

  void _switchTab(int index, {int? recordsSubTab}) {
    setState(() {
      selectedIndex = index;
      if (recordsSubTab != null) {
        _recordsSubTab = recordsSubTab;
      }
    });
  }

  void openFindDoctor() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FindDoctorPage(),
      ),
    );
  }

  void openFindHospitals() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FindHospitalsScreen(),
      ),
    );
  }

  void showNotifications() {
    showAarogyaNotificationsSheet(context, AppRole.patient);
  }


  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: border),
      boxShadow: const [
        BoxShadow(
          color: Color(0x08000000),
          blurRadius: 8,
          offset: Offset(0, 3),
        ),
      ],
    );
  }

  Widget buildHeader() {
    return Row(
      children: [
        Image.asset(
          'assets/images/logo.png',
          width: 45,
          height: 45,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const SizedBox(
              width: 45,
              height: 45,
              child: Icon(
                Icons.health_and_safety_outlined,
                color: teal,
                size: 35,
              ),
            );
          },
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Image.asset(
            'assets/images/aarogya.png',
            height: 28,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const Text(
                'Aarogya',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: blue,
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 12),
        Material(
          color: Colors.white,
          shape: const CircleBorder(
            side: BorderSide(color: border),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: showNotifications,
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
        const SizedBox(width: 12),
        Material(
          color: Colors.white,
          shape: const CircleBorder(
            side: BorderSide(color: border),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => _switchTab(3),
            customBorder: const CircleBorder(),
            splashColor: teal.withAlpha(40),
            child: SizedBox(
              width: 40,
              height: 40,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Image.asset(
                  'assets/images/profile.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.person_outline,
                      size: 24,
                      color: Color(0xFF43536A),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildGreeting(String name) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello, $name',
          style: const TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.bold,
            color: dark,
          ),
        ),
        const SizedBox(height: 3),
        const Text(
          'How are you feeling today?',
          style: TextStyle(
            fontSize: 17,
            color: grey,
          ),
        ),
      ],
    );
  }

  Widget buildSearchBar() {
    return TextField(
      readOnly: true,
      showCursor: false,
      onTap: openFindDoctor,
      style: const TextStyle(
        fontSize: 16,
        color: dark,
      ),
      decoration: InputDecoration(
        hintText: 'Search doctors, hospitals...',
        hintStyle: const TextStyle(
          color: grey,
          fontSize: 16,
        ),
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: Color(0xFF94A5BD),
          size: 25,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 17,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: blue),
        ),
      ),
    );
  }

  Widget buildQuickAction({
    required IconData icon,
    required String title,
    required Color iconColor,
    required Color iconBackground,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(
            minHeight: 120,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 6,
            vertical: 12,
          ),
          decoration: cardDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 24,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: dark,
                  fontSize: 13,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildQuickActions() {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          buildQuickAction(
            icon: Icons.calendar_today_outlined,
            title: 'Book\nAppointment',
            iconColor: blue,
            iconBackground: lightBlue,
            onTap: openFindDoctor,
          ),
          const SizedBox(width: 12),
          buildQuickAction(
            icon: Icons.description_outlined,
            title: 'Medical\nRecords',
            iconColor: teal,
            iconBackground: lightTeal,
            onTap: () => _switchTab(2, recordsSubTab: 0),
          ),
          const SizedBox(width: 12),
          buildQuickAction(
            icon: Icons.location_on_outlined,
            title: 'Find Hospitals',
            iconColor: blue,
            iconBackground: lightBlue,
            onTap: openFindHospitals,
          ),
        ],
      ),
    );
  }

  Widget buildAppointmentCard(AppointmentModel? upcoming) {
    if (upcoming == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: cardDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Upcoming Appointment',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: dark,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'No upcoming appointments scheduled yet. Find a verified doctor and book your next consultation.',
              style: TextStyle(
                fontSize: 14,
                color: grey,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 36,
              child: ElevatedButton(
                onPressed: openFindDoctor,
                style: ElevatedButton.styleFrom(
                  backgroundColor: teal,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                child: const Text(
                  'Book Now',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Upcoming Appointment',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: dark,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: lightTeal,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(
                  relativeDayBadge(upcoming.date),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF00877B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 23),
          Row(
            children: [
              Image.asset(
                'assets/images/profile.png',
                width: 65,
                height: 65,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.account_circle_outlined,
                    size: 65,
                    color: grey,
                  );
                },
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      upcoming.doctorName,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: dark,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      upcoming.doctorSpecialty,
                      style: const TextStyle(
                        fontSize: 15,
                        color: grey,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      upcoming.hospital,
                      style: const TextStyle(
                        fontSize: 14,
                        color: grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(
            color: border,
            thickness: 1,
          ),
          const SizedBox(height: 3),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Date',
                      style: TextStyle(
                        color: grey,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      formatReadableDate(upcoming.date),
                      style: const TextStyle(
                        color: dark,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Time',
                      style: TextStyle(
                        color: grey,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      upcoming.timeSlot,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 36,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        AppointmentDetailScreen(appointmentId: upcoming.id),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: teal,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
              child: const Text(
                'View Details',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildHealthService({
    required IconData icon,
    required String title,
    required Color iconColor,
    required Color iconBackground,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(
            minHeight: 108,
          ),
          padding: const EdgeInsets.all(16),
          decoration: cardDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 23,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: dark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHealthServices() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Health Services',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: dark,
          ),
        ),
        const SizedBox(height: 13),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildHealthService(
                icon: Icons.medication_outlined,
                title: 'My Prescriptions',
                iconColor: blue,
                iconBackground: lightBlue,
                onTap: () => _switchTab(2, recordsSubTab: 0),
              ),
              const SizedBox(width: 13),
              buildHealthService(
                icon: Icons.monitor_heart_outlined,
                title: 'Lab Reports',
                iconColor: teal,
                iconBackground: lightTeal,
                onTap: () => _switchTab(2, recordsSubTab: 1),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildHealthService(
                icon: Icons.confirmation_number_outlined,
                title: 'Live Queue',
                iconColor: teal,
                iconBackground: lightTeal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const QueueStatusScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(width: 13),
              buildHealthService(
                icon: Icons.self_improvement_outlined,
                title: 'Health & Wellness',
                iconColor: blue,
                iconBackground: lightBlue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HealthWellnessHubScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildHealthService(
                icon: Icons.family_restroom_outlined,
                title: 'Family Care',
                iconColor: blue,
                iconBackground: lightBlue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FamilyManagementScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(width: 13),
              buildHealthService(
                icon: Icons.receipt_long_outlined,
                title: 'Payments &\nReceipts',
                iconColor: teal,
                iconBackground: lightTeal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PaymentHistoryScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildHealthService(
                icon: Icons.medical_information_outlined,
                title: 'Symptom Guide',
                iconColor: teal,
                iconBackground: lightTeal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SymptomGuidanceScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(width: 13),
              buildHealthService(
                icon: Icons.alarm_outlined,
                title: 'Med Reminders',
                iconColor: blue,
                iconBackground: lightBlue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MedicationRemindersScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildBottomNavigation() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: border),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 0,
        selectedItemColor: blue,
        unselectedItemColor: const Color(0xFF94A5BD),
        selectedFontSize: 11,
        unselectedFontSize: 11,
        iconSize: 26,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            label: 'Appointments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description_outlined),
            label: 'Records',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeBody(AppStateViewModel state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        16, 22, 16, 12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildHeader(),
          const SizedBox(height: 26),
          buildGreeting(state.currentUser?.greetingName ?? 'User'),
          const SizedBox(height: 24),
          buildSearchBar(),
          const SizedBox(height: 24),
          buildQuickActions(),
          const SizedBox(height: 24),
          buildAppointmentCard(state.nextPatientUpcomingAppointment),
          const SizedBox(height: 24),
          buildHealthServices(),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: switch (selectedIndex) {
          0 => _buildHomeBody(state),
          1 => const PatientAppointmentsView(),
          2 => MedicalRecordsView(initialSubTab: _recordsSubTab),
          _ => PatientProfileView(onSwitchTab: _switchTab),
        },
      ),
      bottomNavigationBar: buildBottomNavigation(),
    );
  }
}
