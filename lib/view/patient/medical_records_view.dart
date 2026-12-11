import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/features/information_security/security_demo.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/patient/medication_reminders_screen.dart';
import 'package:aarogya/view/patient/record_detail_screens.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class MedicalRecordsView extends StatefulWidget {
  final int initialSubTab;

  const MedicalRecordsView({super.key, this.initialSubTab = 0});

  @override
  State<MedicalRecordsView> createState() => _MedicalRecordsViewState();
}

class _MedicalRecordsViewState extends State<MedicalRecordsView> {
  late int _subTabIndex;
  String _medicineQuery = '';
  String _medicineCategory = 'All';

  @override
  void initState() {
    super.initState();
    _subTabIndex = widget.initialSubTab.clamp(0, 2);
  }

  @override
  void didUpdateWidget(covariant MedicalRecordsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialSubTab != widget.initialSubTab) {
      _subTabIndex = widget.initialSubTab.clamp(0, 2);
    }
  }

  void _showMedicineDetails(MedicineInfoModel med) {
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
            child: SingleChildScrollView(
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AarogyaColors.lightTeal,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.medication_outlined,
                          color: AarogyaColors.teal,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              med.name,
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: AarogyaColors.dark,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${med.genericName} · ${med.strength} ${med.dosageForm}',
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
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: med.requiresPrescription
                              ? AarogyaColors.warningBg
                              : AarogyaColors.lightTeal,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          med.requiresPrescription
                              ? 'Prescription Required'
                              : 'Over-the-Counter',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: med.requiresPrescription
                                ? AarogyaColors.warningText
                                : AarogyaColors.successText,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Est. NPR ${med.priceNpr}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _medSection('Uses', med.uses),
                  _medSection('Dosage Guidance', med.dosageGuidance),
                  _medSection('Common Side Effects', med.sideEffects),
                  _medSection('Precautions', med.precautions),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AarogyaColors.lightBlue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Medical Disclaimer: Information shown here is for general reference only. Always consult a qualified doctor or pharmacist before starting or changing medication.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AarogyaColors.grey,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _medSection(String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            body,
            style: const TextStyle(
              fontSize: 13.5,
              color: AarogyaColors.grey,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentButton(int index, String label) {
    final selected = _subTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _subTabIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: selected ? AarogyaColors.blue : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : AarogyaColors.grey,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Medical Records & Medicines',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: AarogyaColors.dark,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Prescriptions, lab reports, and medicine guide',
                style: TextStyle(
                  fontSize: 14,
                  color: AarogyaColors.grey,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Row(
            children: [
              _quickToolChip(
                icon: Icons.upload_file_outlined,
                label: 'History & Uploads',
                color: AarogyaColors.blue,
                bg: AarogyaColors.lightBlue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MedicalHistoryScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
              _quickToolChip(
                icon: Icons.alarm_outlined,
                label: 'Reminders',
                color: AarogyaColors.teal,
                bg: AarogyaColors.lightTeal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MedicationRemindersScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
              _quickToolChip(
                icon: Icons.shield_outlined,
                label: 'Access',
                color: AarogyaColors.blue,
                bg: AarogyaColors.lightBlue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SecurityDemoScreen(),
                    ),
                  );
                },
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
                _buildSegmentButton(0, 'Prescriptions'),
                _buildSegmentButton(1, 'Lab Reports'),
                _buildSegmentButton(2, 'Medicines'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Expanded(
          child: switch (_subTabIndex) {
            0 => _buildPrescriptionsTab(state.prescriptions),
            1 => _buildLabReportsTab(state.labReports),
            _ => _buildMedicinesTab(state.medicines),
          },
        ),
      ],
    );
  }

  Widget _quickToolChip({
    required IconData icon,
    required String label,
    required Color color,
    required Color bg,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withAlpha(60)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 15, color: color),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrescriptionsTab(List<PrescriptionModel> prescriptions) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      itemCount: prescriptions.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final rx = prescriptions[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PrescriptionDetailScreen(prescription: rx),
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
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AarogyaColors.lightBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.medication_outlined,
                        color: AarogyaColors.blue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            rx.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          Text(
                            '${rx.doctorName} · ${rx.dateLabel}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AarogyaColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AarogyaColors.grey),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Diagnosis: ${rx.diagnosis}',
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AarogyaColors.teal,
                  ),
                ),
                const SizedBox(height: 8),
                ...rx.medicines.map(
                  (m) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '• ',
                          style: TextStyle(
                            color: AarogyaColors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            m,
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: AarogyaColors.dark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (rx.notes.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Note: ${rx.notes}',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AarogyaColors.grey,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLabReportsTab(List<LabReportModel> reports) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      itemCount: reports.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final report = reports[index];
        final isNormal = report.status.toLowerCase() == 'normal';
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => LabReportDetailScreen(report: report),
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
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AarogyaColors.lightTeal,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.monitor_heart_outlined,
                        color: AarogyaColors.teal,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            report.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          Text(
                            '${report.labName} · ${report.dateLabel}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AarogyaColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: isNormal
                            ? AarogyaColors.lightTeal
                            : AarogyaColors.warningBg,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        report.status,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: isNormal
                              ? AarogyaColors.successText
                              : AarogyaColors.warningText,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  report.summary,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: AarogyaColors.grey,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(height: 1, color: AarogyaColors.border),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: report.keyMetrics.entries.map((e) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AarogyaColors.background,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AarogyaColors.border),
                      ),
                      child: Text(
                        '${e.key}: ${e.value}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMedicinesTab(List<MedicineInfoModel> allMedicines) {
    final categories = [
      'All',
      ...{for (final m in allMedicines) m.category},
    ];
    final query = _medicineQuery.trim().toLowerCase();
    final filtered = allMedicines.where((m) {
      final matchesCat =
          _medicineCategory == 'All' || m.category == _medicineCategory;
      final matchesQuery = m.name.toLowerCase().contains(query) ||
          m.genericName.toLowerCase().contains(query) ||
          m.uses.toLowerCase().contains(query);
      return matchesCat && matchesQuery;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            onChanged: (v) => setState(() => _medicineQuery = v),
            decoration: InputDecoration(
              hintText: 'Search medicines, uses, generic names...',
              hintStyle: const TextStyle(
                color: AarogyaColors.grey,
                fontSize: 14,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: AarogyaColors.mutedIcon,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 13),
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
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final cat = categories[index];
              final selected = _medicineCategory == cat;
              return ChoiceChip(
                label: Text(cat),
                selected: selected,
                selectedColor: AarogyaColors.teal,
                backgroundColor: Colors.white,
                side: BorderSide(
                  color: selected ? AarogyaColors.teal : AarogyaColors.border,
                ),
                labelStyle: TextStyle(
                  color: selected ? Colors.white : AarogyaColors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _medicineCategory = cat),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: filtered.isEmpty
              ? const Center(
                  child: Text(
                    'No matching medicine information found.',
                    style: TextStyle(color: AarogyaColors.grey),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final med = filtered[index];
                    return InkWell(
                      onTap: () => _showMedicineDetails(med),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        decoration: aarogyaCardDecoration(),
                        child: Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: AarogyaColors.lightTeal,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.medication_liquid_outlined,
                                color: AarogyaColors.teal,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    med.name,
                                    style: const TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.bold,
                                      color: AarogyaColors.dark,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${med.strength} · ${med.category}',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AarogyaColors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    med.uses,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AarogyaColors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'NPR ${med.priceNpr}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AarogyaColors.dark,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  med.requiresPrescription ? 'Rx' : 'OTC',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.bold,
                                    color: med.requiresPrescription
                                        ? AarogyaColors.warningText
                                        : AarogyaColors.successText,
                                  ),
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
