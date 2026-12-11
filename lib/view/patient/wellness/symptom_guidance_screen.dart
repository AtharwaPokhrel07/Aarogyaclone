import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/body/doctor_search_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class SymptomGuidanceScreen extends StatefulWidget {
  const SymptomGuidanceScreen({super.key});

  @override
  State<SymptomGuidanceScreen> createState() => _SymptomGuidanceScreenState();
}

class _SymptomGuidanceScreenState extends State<SymptomGuidanceScreen> {
  String _selectedArea = 'All';
  String _searchQuery = '';

  void _showGuidanceSheet(SymptomGuidanceModel item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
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
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AarogyaColors.lightTeal,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Suggested Specialist: ${item.recommendedSpecialty}',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color: AarogyaColors.successText,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  item.symptomName,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.guidanceSummary,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AarogyaColors.grey,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'General Preparation & Self-Care',
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 8),
                ...item.selfCareTips.map(
                  (tip) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle_outline,
                          color: AarogyaColors.teal,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            tip,
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: AarogyaColors.dark,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AarogyaColors.dangerBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        color: AarogyaColors.dangerText,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.urgentCareWarning,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AarogyaColors.dangerText,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(sheetContext);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FindDoctorPage(
                            initialSpecialty: item.specialtyCategory,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.search_rounded, size: 20),
                    label: Text(
                      'Find ${item.recommendedSpecialty}s',
                      style: const TextStyle(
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
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = context.watch<AppStateViewModel>().symptomGuidanceList;
    final areas = [
      'All',
      ...{for (final i in items) i.bodyArea},
    ];
    final q = _searchQuery.trim().toLowerCase();
    final filtered = items.where((item) {
      final matchesArea =
          _selectedArea == 'All' || item.bodyArea == _selectedArea;
      final matchesSearch = item.symptomName.toLowerCase().contains(q) ||
          item.recommendedSpecialty.toLowerCase().contains(q) ||
          item.bodyArea.toLowerCase().contains(q);
      return matchesArea && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Specialist Guidance',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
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
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AarogyaColors.lightBlue,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AarogyaColors.blue.withAlpha(60),
                    ),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: AarogyaColors.blue,
                        size: 20,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Informational Guide Only — Not a Medical Diagnosis. Use this directory to identify which medical specialty to consult.',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: AarogyaColors.dark,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: InputDecoration(
                    hintText: 'Search symptoms or concerns...',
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
              ],
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: areas.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final area = areas[index];
                final selected = _selectedArea == area;
                return ChoiceChip(
                  label: Text(area),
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
                  onSelected: (_) => setState(() => _selectedArea = area),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'No matching guidance entries found.',
                      style: TextStyle(color: AarogyaColors.grey),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return InkWell(
                        onTap: () => _showGuidanceSheet(item),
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
                                      item.symptomName,
                                      style: const TextStyle(
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.bold,
                                        color: AarogyaColors.dark,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.chevron_right,
                                    color: AarogyaColors.grey,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.guidanceSummary,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AarogyaColors.grey,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 9,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AarogyaColors.lightTeal,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      item.recommendedSpecialty,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AarogyaColors.successText,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    item.bodyArea,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AarogyaColors.grey,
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
      ),
    );
  }
}
