import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/body/book_appointment_screen.dart';
import 'package:aarogya/view/body/doctor_search_screen.dart';
import 'package:aarogya/view/patient/doctor_profile_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class HospitalDetailScreen extends StatefulWidget {
  final HospitalModel hospital;

  const HospitalDetailScreen({super.key, required this.hospital});

  @override
  State<HospitalDetailScreen> createState() => _HospitalDetailScreenState();
}

class _HospitalDetailScreenState extends State<HospitalDetailScreen> {
  String _selectedDepartment = 'All';
  bool _showNavigationSteps = false;

  @override
  Widget build(BuildContext context) {
    final hospital = widget.hospital;
    final allDoctors = context.watch<AppStateViewModel>().doctors;
    final baseName = hospital.name.split(' ').first.toLowerCase();

    final hospitalDoctors = allDoctors.where((doc) {
      final matchesHospital = doc.hospital.toLowerCase().contains(baseName) ||
          doc.city.toLowerCase() == hospital.city.toLowerCase();
      final matchesDept = _selectedDepartment == 'All' ||
          doc.category.toLowerCase() == _selectedDepartment.toLowerCase() ||
          doc.specialty
              .toLowerCase()
              .contains(_selectedDepartment.toLowerCase());
      return matchesHospital && matchesDept;
    }).toList();

    final estimatedDriveMins = (hospital.distanceKm * 4.5).round().clamp(5, 45);

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Hospital Details',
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
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: AarogyaColors.lightBlue,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.local_hospital_outlined,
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
                            hospital.name,
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            hospital.address,
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: AarogyaColors.grey,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                color: Color(0xFFF5AB35),
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${hospital.rating}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AarogyaColors.dark,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '(${hospital.reviews} reviews)',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: AarogyaColors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (hospital.isEmergency24x7)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AarogyaColors.lightTeal,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '24/7 ER',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.bold,
                            color: AarogyaColors.successText,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  hospital.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AarogyaColors.grey,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(height: 1, color: AarogyaColors.border),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _metricTile(
                      Icons.phone_outlined,
                      'Contact',
                      hospital.phone,
                      AarogyaColors.teal,
                    ),
                    const SizedBox(width: 10),
                    _metricTile(
                      Icons.bed_outlined,
                      'Capacity',
                      '${hospital.bedCount} Beds',
                      AarogyaColors.blue,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Hospital helpline: ${hospital.phone}',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.call_outlined, size: 18),
                        label: const Text('Call Desk'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AarogyaColors.teal,
                          side: const BorderSide(color: AarogyaColors.teal),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            _showNavigationSteps = !_showNavigationSteps;
                          });
                        },
                        icon: const Icon(Icons.directions_outlined, size: 18),
                        label: Text(
                          _showNavigationSteps ? 'Hide Route' : 'Navigate',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AarogyaColors.blue,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (_showNavigationSteps) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: aarogyaCardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AarogyaColors.lightTeal,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.navigation_outlined,
                          color: AarogyaColors.teal,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Hospital Navigation Preview',
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.bold,
                                color: AarogyaColors.dark,
                              ),
                            ),
                            Text(
                              '${hospital.distanceKm} km away · Est. $estimatedDriveMins mins drive',
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AarogyaColors.teal,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _routeStep(
                    '1',
                    'Start from your current location in ${hospital.city}',
                  ),
                  _routeStep(
                    '2',
                    'Head along main Ring Road corridor toward ${hospital.address}',
                  ),
                  _routeStep(
                    '3',
                    'Arrive at ${hospital.name} Main OPD & Emergency Gate',
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 18),
          const Text(
            'Departments',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['All', ...hospital.departments].map((dept) {
              final selected = _selectedDepartment == dept;
              return ChoiceChip(
                label: Text(dept),
                selected: selected,
                selectedColor: AarogyaColors.teal,
                backgroundColor: Colors.white,
                side: BorderSide(
                  color: selected ? AarogyaColors.teal : AarogyaColors.border,
                ),
                labelStyle: TextStyle(
                  color: selected ? Colors.white : AarogyaColors.grey,
                  fontWeight: FontWeight.w600,
                  fontSize: 12.5,
                ),
                onSelected: (_) => setState(() => _selectedDepartment = dept),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Available Doctors',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FindDoctorPage(
                        initialSearchQuery: hospital.name.split(' ').first,
                      ),
                    ),
                  );
                },
                child: const Text(
                  'Browse All',
                  style: TextStyle(color: AarogyaColors.blue),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (hospitalDoctors.isEmpty)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: aarogyaCardDecoration(),
              child: const Text(
                'No doctors listed under this department filter. Select "All" to see all available specialists.',
                style: TextStyle(color: AarogyaColors.grey, fontSize: 13.5),
              ),
            )
          else
            ...hospitalDoctors.map(
              (doctor) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(15),
                decoration: aarogyaCardDecoration(),
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DoctorProfileScreen(doctor: doctor),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AarogyaColors.lightBlue,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Image.asset(
                              doctor.image,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.person_outline,
                                color: AarogyaColors.blue,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  doctor.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AarogyaColors.dark,
                                  ),
                                ),
                                Text(
                                  '${doctor.specialty} · ${doctor.experience}',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: AarogyaColors.grey,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'NPR ${doctor.formattedFee} · ${doctor.availabilityLabel}',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: AarogyaColors.teal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BookAppointmentPage(
                                doctor: doctor.toLegacyMap(),
                                initialHospital: hospital.name,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AarogyaColors.blue,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Book Appointment',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _metricTile(IconData icon, String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AarogyaColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AarogyaColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AarogyaColors.grey,
                    ),
                  ),
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color: AarogyaColors.dark,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _routeStep(String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AarogyaColors.lightBlue,
              shape: BoxShape.circle,
            ),
            child: Text(
              number,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AarogyaColors.blue,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13.5,
                color: AarogyaColors.dark,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
