import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class HealthMeasurementsScreen extends StatefulWidget {
  const HealthMeasurementsScreen({super.key});

  @override
  State<HealthMeasurementsScreen> createState() =>
      _HealthMeasurementsScreenState();
}

class _HealthMeasurementsScreenState extends State<HealthMeasurementsScreen> {
  String _selectedType = 'All';

  static const Map<String, String> _units = {
    'Blood Pressure': 'mmHg',
    'Heart Rate': 'bpm',
    'Fasting Blood Sugar': 'mg/dL',
    'Body Weight': 'kg',
    'Oxygen Saturation (SpO2)': '%',
    'Body Temperature': '°F',
  };

  void _showAddMeasurementDialog() {
    String type = 'Blood Pressure';
    final valueController = TextEditingController();
    final notesController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: const Text(
            'Log Health Measurement',
            style: TextStyle(
              color: AarogyaColors.dark,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: type,
                    decoration: const InputDecoration(
                      labelText: 'Measurement Type',
                      border: OutlineInputBorder(),
                    ),
                    items: _units.keys
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setDialogState(() => type = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: valueController,
                    decoration: InputDecoration(
                      labelText: 'Value (${_units[type]})',
                      hintText: type == 'Blood Pressure' ? 'e.g. 120/80' : 'e.g. 72',
                      border: const OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Enter a value' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: notesController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Notes (optional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) return;
                context.read<AppStateViewModel>().addHealthMeasurement(
                      HealthMeasurementModel(
                        id: 'hm_${DateTime.now().millisecondsSinceEpoch}',
                        type: type,
                        value: valueController.text.trim(),
                        unit: _units[type] ?? '',
                        status: 'Recorded',
                        recordedAtLabel: 'Just now',
                        notes: notesController.text.trim(),
                      ),
                    );
                Navigator.pop(dialogContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Measurement saved')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AarogyaColors.teal,
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final measurements = context.watch<AppStateViewModel>().healthMeasurements;
    final types = [
      'All',
      ...{for (final m in measurements) m.type},
    ];
    final filtered = _selectedType == 'All'
        ? measurements
        : measurements.where((m) => m.type == _selectedType).toList();

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Health Measurements',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddMeasurementDialog,
        backgroundColor: AarogyaColors.teal,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Log Reading',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: types.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final t = types[index];
                final selected = _selectedType == t;
                return ChoiceChip(
                  label: Text(t),
                  selected: selected,
                  selectedColor: AarogyaColors.blue,
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: selected ? AarogyaColors.blue : AarogyaColors.border,
                  ),
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AarogyaColors.grey,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => setState(() => _selectedType = t),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
              itemCount: filtered.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final m = filtered[index];
                return Container(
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
                              Icons.monitor_heart_outlined,
                              color: AarogyaColors.blue,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  m.type,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: AarogyaColors.dark,
                                  ),
                                ),
                                Text(
                                  m.recordedAtLabel,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AarogyaColors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${m.value} ${m.unit}',
                                style: const TextStyle(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.bold,
                                  color: AarogyaColors.dark,
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.only(top: 3),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AarogyaColors.lightTeal,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  m.status,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AarogyaColors.successText,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      if (m.notes.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          m.notes,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AarogyaColors.grey,
                          ),
                        ),
                      ],
                    ],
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
