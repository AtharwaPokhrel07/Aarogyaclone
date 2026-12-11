import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/body/doctor_search_screen.dart';
import 'package:aarogya/view/patient/hospital_detail_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class FindHospitalsScreen extends StatefulWidget {
  const FindHospitalsScreen({super.key});

  @override
  State<FindHospitalsScreen> createState() => _FindHospitalsScreenState();
}

class _FindHospitalsScreenState extends State<FindHospitalsScreen> {
  String _searchQuery = '';
  String _selectedCity = 'All';
  String _selectedDepartment = 'All';
  bool _onlyEmergency24x7 = false;

  void _showHospitalDetails(HospitalModel hospital) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AarogyaColors.border,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AarogyaColors.lightBlue,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.local_hospital_outlined,
                        color: AarogyaColors.blue,
                        size: 26,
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
                          const SizedBox(height: 3),
                          Text(
                            hospital.address,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AarogyaColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  hospital.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AarogyaColors.grey,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _metricChip(
                      Icons.phone_outlined,
                      hospital.phone,
                      AarogyaColors.teal,
                    ),
                    const SizedBox(width: 10),
                    _metricChip(
                      Icons.bed_outlined,
                      '${hospital.bedCount} Beds',
                      AarogyaColors.blue,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Departments',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: hospital.departments
                      .map(
                        (dept) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AarogyaColors.lightTeal,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            dept,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AarogyaColors.successText,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(sheetContext);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FindDoctorPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AarogyaColors.blue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Find Doctors at This Hospital',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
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

  Widget _metricChip(IconData icon, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: AarogyaColors.background,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AarogyaColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AarogyaColors.dark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hospitals = context.watch<AppStateViewModel>().hospitals;
    final query = _searchQuery.trim().toLowerCase();

    final allDepartments = [
      'All',
      ...{for (final h in hospitals) ...h.departments},
    ];

    final filtered = hospitals.where((h) {
      final matchesCity = _selectedCity == 'All' || h.city == _selectedCity;
      final matchesDept = _selectedDepartment == 'All' ||
          h.departments.contains(_selectedDepartment);
      final matchesEr = !_onlyEmergency24x7 || h.isEmergency24x7;
      final matchesSearch = h.name.toLowerCase().contains(query) ||
          h.address.toLowerCase().contains(query) ||
          h.departments.any((d) => d.toLowerCase().contains(query));
      return matchesCity && matchesDept && matchesEr && matchesSearch;
    }).toList()
      ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Nearby Hospitals',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 21,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Column(
              children: [
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search hospitals or departments...',
                    hintStyle: const TextStyle(
                      color: AarogyaColors.grey,
                      fontSize: 15,
                    ),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AarogyaColors.mutedIcon,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AarogyaColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AarogyaColors.blue),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ...['All', 'Kathmandu', 'Lalitpur'].map((city) {
                        final selected = _selectedCity == city;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(city),
                            selected: selected,
                            selectedColor: AarogyaColors.blue,
                            backgroundColor: Colors.white,
                            side: BorderSide(
                              color: selected
                                  ? AarogyaColors.blue
                                  : AarogyaColors.border,
                            ),
                            labelStyle: TextStyle(
                              color:
                                  selected ? Colors.white : AarogyaColors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) =>
                                setState(() => _selectedCity = city),
                          ),
                        );
                      }),
                      FilterChip(
                        label: const Text('24/7 ER'),
                        selected: _onlyEmergency24x7,
                        selectedColor: AarogyaColors.teal,
                        backgroundColor: Colors.white,
                        checkmarkColor: Colors.white,
                        side: BorderSide(
                          color: _onlyEmergency24x7
                              ? AarogyaColors.teal
                              : AarogyaColors.border,
                        ),
                        labelStyle: TextStyle(
                          color: _onlyEmergency24x7
                              ? Colors.white
                              : AarogyaColors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (v) =>
                            setState(() => _onlyEmergency24x7 = v),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: allDepartments.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final dept = allDepartments[index];
                      final selected = _selectedDepartment == dept;
                      return ChoiceChip(
                        label: Text(dept),
                        selected: selected,
                        selectedColor: AarogyaColors.teal,
                        backgroundColor: Colors.white,
                        side: BorderSide(
                          color: selected
                              ? AarogyaColors.teal
                              : AarogyaColors.border,
                        ),
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : AarogyaColors.grey,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (_) =>
                            setState(() => _selectedDepartment = dept),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'No hospitals match your search.',
                      style: TextStyle(color: AarogyaColors.grey, fontSize: 15),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final hospital = filtered[index];
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  HospitalDetailScreen(hospital: hospital),
                            ),
                          );
                        },
                        onLongPress: () => _showHospitalDetails(hospital),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: aarogyaCardDecoration(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: AarogyaColors.lightBlue,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: const Icon(
                                      Icons.local_hospital_outlined,
                                      color: AarogyaColors.blue,
                                      size: 26,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          hospital.name,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: AarogyaColors.dark,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.location_on_outlined,
                                              size: 15,
                                              color: AarogyaColors.teal,
                                            ),
                                            const SizedBox(width: 4),
                                            Expanded(
                                              child: Text(
                                                '${hospital.address} · ${hospital.distanceKm} km',
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  color: AarogyaColors.grey,
                                                ),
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
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AarogyaColors.lightTeal,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text(
                                        '24/7 ER',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: AarogyaColors.successText,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 12),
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
                                      fontSize: 12,
                                      color: AarogyaColors.grey,
                                    ),
                                  ),
                                  const Spacer(),
                                  const Text(
                                    'View Details',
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
      ),
    );
  }
}
