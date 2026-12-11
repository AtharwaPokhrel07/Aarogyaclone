import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class MedicationRemindersScreen extends StatelessWidget {
  const MedicationRemindersScreen({super.key});

  void _showAddReminderDialog(BuildContext context) {
    final nameController = TextEditingController();
    final dosageController = TextEditingController(text: '1 tablet');
    final timeController = TextEditingController(text: '09:00 AM');
    final scheduleController = TextEditingController(text: 'Daily · After Meal');
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Add Medication Reminder',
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
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Medicine Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: dosageController,
                  decoration: const InputDecoration(
                    labelText: 'Dosage (e.g. 1 tablet)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: timeController,
                  decoration: const InputDecoration(
                    labelText: 'Reminder Time (e.g. 08:30 AM)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: scheduleController,
                  decoration: const InputDecoration(
                    labelText: 'Frequency / Meal Timing',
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
              context.read<AppStateViewModel>().addMedicationReminder(
                    MedicationReminderModel(
                      id: 'rem_${DateTime.now().millisecondsSinceEpoch}',
                      medicineName: nameController.text.trim(),
                      dosage: dosageController.text.trim(),
                      scheduleLabel: scheduleController.text.trim(),
                      timeLabel: timeController.text.trim(),
                    ),
                  );
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Medication reminder added')),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();
    final reminders = state.medicationReminders;
    final takenCount = reminders.where((r) => r.takenToday).length;

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Medication Reminders',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddReminderDialog(context),
        backgroundColor: AarogyaColors.teal,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.alarm_add_outlined),
        label: const Text(
          'Add Reminder',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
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
                      const Text(
                        "Today's Adherence",
                        style: TextStyle(
                          fontSize: 13,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$takenCount of ${reminders.length} doses taken',
                        style: const TextStyle(
                          fontSize: 18,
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
          const SizedBox(height: 16),
          ...reminders.map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: aarogyaCardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.medicineName,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AarogyaColors.dark,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${item.dosage} · ${item.scheduleLabel}',
                              style: const TextStyle(
                                fontSize: 13,
                                color: AarogyaColors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: item.isActive,
                        activeThumbColor: AarogyaColors.teal,
                        onChanged: (v) =>
                            state.toggleMedicationReminderActive(item.id, v),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AarogyaColors.lightBlue,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.access_time_outlined,
                              size: 14,
                              color: AarogyaColors.blue,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              item.timeLabel,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: AarogyaColors.blue,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () => state.toggleMedicationTakenToday(item.id),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: item.takenToday
                                ? AarogyaColors.lightTeal
                                : AarogyaColors.background,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: item.takenToday
                                  ? AarogyaColors.teal
                                  : AarogyaColors.border,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                item.takenToday
                                    ? Icons.check_circle
                                    : Icons.radio_button_unchecked,
                                size: 16,
                                color: item.takenToday
                                    ? AarogyaColors.successText
                                    : AarogyaColors.grey,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                item.takenToday ? 'Taken' : 'Mark Taken',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: item.takenToday
                                      ? AarogyaColors.successText
                                      : AarogyaColors.dark,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
