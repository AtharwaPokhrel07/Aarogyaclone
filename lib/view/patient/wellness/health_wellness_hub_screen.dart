import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/view/patient/medication_reminders_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'health_articles_screen.dart';
import 'health_measurements_screen.dart';
import 'lifestyle_tracking_screen.dart';
import 'symptom_guidance_screen.dart';
import 'wellness_support_screens.dart';

class HealthWellnessHubScreen extends StatelessWidget {
  const HealthWellnessHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();
    final lifestyle = state.todayLifestyle;
    final latestBp = state.healthMeasurements
        .where((m) => m.type == 'Blood Pressure')
        .firstOrNull;
    final upcomingVaccines =
        state.vaccinations.where((v) => v.status != 'Completed').length;

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Health & Wellness',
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
                  "Today's Health Overview",
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _summaryPill(
                      Icons.directions_walk_outlined,
                      '${lifestyle.steps}',
                      'Steps',
                      AarogyaColors.blue,
                      AarogyaColors.lightBlue,
                    ),
                    const SizedBox(width: 10),
                    _summaryPill(
                      Icons.water_drop_outlined,
                      '${lifestyle.waterGlasses}/${lifestyle.waterGoal}',
                      'Water',
                      AarogyaColors.teal,
                      AarogyaColors.lightTeal,
                    ),
                    const SizedBox(width: 10),
                    _summaryPill(
                      Icons.favorite_border,
                      latestBp?.value ?? '122/79',
                      'BP mmHg',
                      AarogyaColors.blue,
                      AarogyaColors.lightBlue,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Tracking & Preventive Care',
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          const SizedBox(height: 10),
          _hubTile(
            context,
            icon: Icons.monitor_heart_outlined,
            fg: AarogyaColors.blue,
            bg: AarogyaColors.lightBlue,
            title: 'Health Measurements',
            subtitle: 'Blood pressure, heart rate, sugar & history',
            destination: const HealthMeasurementsScreen(),
          ),
          _hubTile(
            context,
            icon: Icons.self_improvement_outlined,
            fg: AarogyaColors.teal,
            bg: AarogyaColors.lightTeal,
            title: 'Lifestyle & Daily Activity',
            subtitle: 'Steps, hydration, sleep & daily mood log',
            destination: const LifestyleTrackingScreen(),
          ),
          _hubTile(
            context,
            icon: Icons.medical_information_outlined,
            fg: AarogyaColors.blue,
            bg: AarogyaColors.lightBlue,
            title: 'Symptom-Based Specialist Guide',
            subtitle: 'Informational guidance to choose the right specialist',
            destination: const SymptomGuidanceScreen(),
          ),
          _hubTile(
            context,
            icon: Icons.menu_book_outlined,
            fg: AarogyaColors.teal,
            bg: AarogyaColors.lightTeal,
            title: 'Health Education & Articles',
            subtitle: '${state.healthArticles.length} doctor-reviewed wellness reads',
            destination: const HealthArticlesScreen(),
          ),
          _hubTile(
            context,
            icon: Icons.vaccines_outlined,
            fg: AarogyaColors.blue,
            bg: AarogyaColors.lightBlue,
            title: 'Vaccination Reminders',
            subtitle: '$upcomingVaccines upcoming immunization reminder(s)',
            destination: const VaccinationRemindersScreen(),
          ),
          _hubTile(
            context,
            icon: Icons.alarm_outlined,
            fg: AarogyaColors.teal,
            bg: AarogyaColors.lightTeal,
            title: 'Medication Reminders',
            subtitle: 'Daily schedules and dose tracking',
            destination: const MedicationRemindersScreen(),
          ),
          _hubTile(
            context,
            icon: Icons.health_and_safety_outlined,
            fg: AarogyaColors.blue,
            bg: AarogyaColors.lightBlue,
            title: 'Health Insurance Info',
            subtitle: state.healthInsurance.providerName,
            destination: const HealthInsuranceScreen(),
          ),
          _hubTile(
            context,
            icon: Icons.emergency_outlined,
            fg: AarogyaColors.dangerText,
            bg: AarogyaColors.dangerBg,
            title: 'Emergency Contacts & Helplines',
            subtitle: '${state.emergencyContacts.length} saved contact(s)',
            destination: const EmergencyContactsScreen(),
          ),
        ],
      ),
    );
  }

  Widget _summaryPill(
    IconData icon,
    String value,
    String label,
    Color fg,
    Color bg,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: fg, size: 20),
            const SizedBox(height: 6),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AarogyaColors.dark,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 11.5, color: AarogyaColors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _hubTile(
    BuildContext context, {
    required IconData icon,
    required Color fg,
    required Color bg,
    required String title,
    required String subtitle,
    required Widget destination,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: aarogyaCardDecoration(),
      child: Material(
        color: Colors.transparent,
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: fg),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: const TextStyle(fontSize: 12.5, color: AarogyaColors.grey),
          ),
          trailing: const Icon(Icons.chevron_right, color: AarogyaColors.grey),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => destination),
            );
          },
        ),
      ),
    );
  }
}
