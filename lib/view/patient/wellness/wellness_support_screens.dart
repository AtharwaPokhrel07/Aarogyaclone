import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class VaccinationRemindersScreen extends StatelessWidget {
  const VaccinationRemindersScreen({super.key});

  void _showAddVaccineDialog(BuildContext context) {
    final nameController = TextEditingController();
    final doseController = TextEditingController(text: 'Booster Dose');
    final dateController = TextEditingController(text: 'Dec 15, 2026');
    final clinicController = TextEditingController(text: 'HAMS Hospital Clinic');
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Add Vaccination Reminder',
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
                    labelText: 'Vaccine Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: doseController,
                  decoration: const InputDecoration(
                    labelText: 'Dose Information',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: dateController,
                  decoration: const InputDecoration(
                    labelText: 'Due Date',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: clinicController,
                  decoration: const InputDecoration(
                    labelText: 'Clinic / Hospital',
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
              context.read<AppStateViewModel>().addVaccinationReminder(
                    VaccinationReminderModel(
                      id: 'vac_${DateTime.now().millisecondsSinceEpoch}',
                      vaccineName: nameController.text.trim(),
                      doseInfo: doseController.text.trim(),
                      dueDateLabel: dateController.text.trim(),
                      status: 'Upcoming',
                      clinicName: clinicController.text.trim(),
                    ),
                  );
              Navigator.pop(dialogContext);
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
    final items = state.vaccinations;

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Vaccination Reminders',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddVaccineDialog(context),
        backgroundColor: AarogyaColors.teal,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.vaccines_outlined),
        label: const Text(
          'Add Vaccine',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final vac = items[index];
          final completed = vac.status == 'Completed';
          final dueSoon = vac.status == 'Due Soon';
          return Container(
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
                        color: completed
                            ? AarogyaColors.lightTeal
                            : AarogyaColors.lightBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.vaccines_outlined,
                        color: completed
                            ? AarogyaColors.teal
                            : AarogyaColors.blue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            vac.vaccineName,
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          Text(
                            '${vac.doseInfo} · ${vac.dueDateLabel}',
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
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: completed
                            ? AarogyaColors.lightTeal
                            : dueSoon
                                ? AarogyaColors.warningBg
                                : AarogyaColors.lightBlue,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        vac.status,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: completed
                              ? AarogyaColors.successText
                              : dueSoon
                                  ? AarogyaColors.warningText
                                  : AarogyaColors.blue,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  vac.clinicName,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AarogyaColors.grey,
                  ),
                ),
                if (!completed) ...[
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () {
                        state.markVaccinationCompleted(vac.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${vac.vaccineName} marked completed'),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.check_circle_outline,
                        size: 18,
                        color: AarogyaColors.teal,
                      ),
                      label: const Text(
                        'Mark Completed',
                        style: TextStyle(
                          color: AarogyaColors.teal,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class HealthInsuranceScreen extends StatelessWidget {
  const HealthInsuranceScreen({super.key});

  void _showEditPolicyDialog(BuildContext context, HealthInsuranceModel current) {
    final providerController = TextEditingController(text: current.providerName);
    final policyController = TextEditingController(text: current.policyNumber);
    final memberController = TextEditingController(text: current.memberId);
    final validityController = TextEditingController(text: current.validUntil);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Update Insurance Policy',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: providerController,
                decoration: const InputDecoration(
                  labelText: 'Insurance Provider',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: policyController,
                decoration: const InputDecoration(
                  labelText: 'Policy Number',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: memberController,
                decoration: const InputDecoration(
                  labelText: 'Member ID',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: validityController,
                decoration: const InputDecoration(
                  labelText: 'Valid Until',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<AppStateViewModel>().updateHealthInsurance(
                    current.copyWith(
                      providerName: providerController.text.trim(),
                      policyNumber: policyController.text.trim(),
                      memberId: memberController.text.trim(),
                      validUntil: validityController.text.trim(),
                    ),
                  );
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Insurance details updated')),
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
    final ins = context.watch<AppStateViewModel>().healthInsurance;
    final usedRatio = ins.coverageAmountNpr == 0
        ? 0.0
        : (ins.usedAmountNpr / ins.coverageAmountNpr).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Health Insurance',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
        actions: [
          IconButton(
            tooltip: 'Edit Policy',
            onPressed: () => _showEditPolicyDialog(context, ins),
            icon: const Icon(Icons.edit_outlined, color: AarogyaColors.teal),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: aarogyaCardDecoration(
              color: AarogyaColors.lightBlue,
              borderColor: AarogyaColors.blue.withAlpha(80),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.health_and_safety_outlined,
                        color: AarogyaColors.blue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ins.providerName,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          Text(
                            ins.planType,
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
                _row('Policy Number', ins.policyNumber),
                _row('Member ID', ins.memberId),
                _row('Valid Until', ins.validUntil),
                _row('24/7 Claim Desk', ins.emergencyHelpline),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Annual Coverage Summary',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 12),
                _row('Total Coverage', 'NPR ${ins.coverageAmountNpr}'),
                _row('Utilized This Year', 'NPR ${ins.usedAmountNpr}'),
                _row('Remaining Balance', 'NPR ${ins.remainingAmountNpr}'),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: usedRatio,
                    minHeight: 9,
                    backgroundColor: AarogyaColors.background,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AarogyaColors.teal),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Covered Members',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 10),
                ...ins.coveredMembers.map(
                  (m) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.verified_outlined,
                          size: 18,
                          color: AarogyaColors.teal,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          m,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AarogyaColors.dark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 13.5, color: AarogyaColors.grey),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AarogyaColors.dark,
            ),
          ),
        ],
      ),
    );
  }
}

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key});

  void _showAddContactDialog(BuildContext context) {
    final nameController = TextEditingController();
    final relationController = TextEditingController();
    final phoneController = TextEditingController();
    bool isPrimary = false;
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: const Text(
            'Add Emergency Contact',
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
                      labelText: 'Contact Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: relationController,
                    decoration: const InputDecoration(
                      labelText: 'Relation (e.g. Spouse, Sibling)',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => (v == null || v.trim().length < 7)
                        ? 'Enter valid number'
                        : null,
                  ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: isPrimary,
                    activeColor: AarogyaColors.teal,
                    title: const Text(
                      'Set as Primary Emergency Contact',
                      style: TextStyle(fontSize: 13),
                    ),
                    onChanged: (v) =>
                        setDialogState(() => isPrimary = v ?? false),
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
                context.read<AppStateViewModel>().addEmergencyContact(
                      EmergencyContactModel(
                        id: 'emg_${DateTime.now().millisecondsSinceEpoch}',
                        name: nameController.text.trim(),
                        relation: relationController.text.trim(),
                        phone: phoneController.text.trim(),
                        isPrimary: isPrimary,
                      ),
                    );
                Navigator.pop(dialogContext);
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
    final state = context.watch<AppStateViewModel>();
    final contacts = state.emergencyContacts;

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Emergency Contacts',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddContactDialog(context),
        backgroundColor: AarogyaColors.teal,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add_outlined),
        label: const Text(
          'Add Contact',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: aarogyaCardDecoration(
              color: AarogyaColors.dangerBg,
              borderColor: AarogyaColors.dangerText.withAlpha(70),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.emergency_outlined,
                      color: AarogyaColors.dangerText,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'National Emergency Helplines (Nepal)',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AarogyaColors.dangerText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _helplineChip(context, 'Ambulance', '102'),
                    const SizedBox(width: 8),
                    _helplineChip(context, 'Police', '100'),
                    const SizedBox(width: 8),
                    _helplineChip(context, 'Fire', '101'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Personal Emergency Contacts',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          const SizedBox(height: 10),
          ...contacts.map(
            (c) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(15),
              decoration: aarogyaCardDecoration(),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: c.isPrimary
                          ? AarogyaColors.lightTeal
                          : AarogyaColors.lightBlue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.call_outlined,
                      color: c.isPrimary
                          ? AarogyaColors.teal
                          : AarogyaColors.blue,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                c.name,
                                style: const TextStyle(
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.bold,
                                  color: AarogyaColors.dark,
                                ),
                              ),
                            ),
                            if (c.isPrimary)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: AarogyaColors.lightTeal,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  'Primary',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AarogyaColors.successText,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${c.relation} · ${c.phone}',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AarogyaColors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Remove',
                    onPressed: () => state.removeEmergencyContact(c.id),
                    icon: const Icon(
                      Icons.delete_outline,
                      color: AarogyaColors.mutedIcon,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _helplineChip(BuildContext context, String label, String number) {
    return Expanded(
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Emergency $label Helpline: $number')),
          );
        },
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Text(
                number,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AarogyaColors.dangerText,
                ),
              ),
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: AarogyaColors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
