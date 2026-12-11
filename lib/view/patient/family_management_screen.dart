import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/body/doctor_search_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class FamilyManagementScreen extends StatelessWidget {
  const FamilyManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final members = context.watch<AppStateViewModel>().familyMembers;

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Family Care Profiles',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FamilyMemberFormScreen()),
          );
        },
        backgroundColor: AarogyaColors.teal,
        foregroundColor: Colors.white,
        elevation: 2,
        icon: const Icon(Icons.person_add_alt_1_outlined),
        label: const Text(
          'Add Member',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: members.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        color: AarogyaColors.lightTeal,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.family_restroom_outlined,
                        color: AarogyaColors.teal,
                        size: 34,
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'No Family Members Added',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AarogyaColors.dark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Add dependents to manage their medical profiles and book doctor visits on their behalf.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AarogyaColors.grey),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
              itemCount: members.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final member = members[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            FamilyMemberDetailScreen(memberId: member.id),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: aarogyaCardDecoration(),
                    child: Row(
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: AarogyaColors.lightTeal,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.person_outline,
                            color: AarogyaColors.teal,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      member.fullName,
                                      style: const TextStyle(
                                        fontSize: 16.5,
                                        fontWeight: FontWeight.bold,
                                        color: AarogyaColors.dark,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 9,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AarogyaColors.lightBlue,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      member.relation,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                        color: AarogyaColors.blue,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${member.age} yrs · ${member.gender} · Blood ${member.bloodGroup}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AarogyaColors.grey,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Conditions: ${member.chronicConditions}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: AarogyaColors.teal,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                          color: AarogyaColors.grey,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class FamilyMemberDetailScreen extends StatelessWidget {
  final String memberId;

  const FamilyMemberDetailScreen({super.key, required this.memberId});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();
    final match = state.familyMembers.where((m) => m.id == memberId);
    if (match.isEmpty) {
      return Scaffold(
        backgroundColor: AarogyaColors.background,
        appBar: AppBar(title: const Text('Family Member')),
        body: const Center(child: Text('Family member not found')),
      );
    }
    final member = match.first;

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Family Medical Profile',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
        actions: [
          IconButton(
            tooltip: 'Edit',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FamilyMemberFormScreen(existing: member),
                ),
              );
            },
            icon: const Icon(Icons.edit_outlined, color: AarogyaColors.teal),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Row(
              children: [
                Container(
                  width: 62,
                  height: 62,
                  decoration: BoxDecoration(
                    color: AarogyaColors.lightTeal,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(
                    Icons.person_outline,
                    color: AarogyaColors.teal,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        member.fullName,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${member.relation} · ${member.age} yrs · ${member.gender}',
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: AarogyaColors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AarogyaColors.lightBlue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    member.bloodGroup,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AarogyaColors.blue,
                    ),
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
                  'Health & Contact Information',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 12),
                _row('Phone', member.phone.isEmpty ? 'Not added' : member.phone),
                _row('Blood Group', member.bloodGroup),
                _row('Known Allergies', member.allergies),
                _row('Chronic Conditions', member.chronicConditions),
                if (member.emergencyNotes.isNotEmpty)
                  _row('Care Notes', member.emergencyNotes),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FindDoctorPage()),
                );
              },
              icon: const Icon(Icons.calendar_today_outlined, size: 19),
              label: Text(
                'Book Appointment for ${member.fullName.split(' ').first}',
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
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: OutlinedButton.icon(
              onPressed: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    title: const Text('Remove Family Member?'),
                    content: Text(
                      'Remove ${member.fullName} from your family care list?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: const Text(
                          'Remove',
                          style: TextStyle(color: AarogyaColors.dangerText),
                        ),
                      ),
                    ],
                  ),
                );
                if (confirmed == true && context.mounted) {
                  state.removeFamilyMember(member.id);
                  Navigator.pop(context);
                }
              },
              icon: const Icon(
                Icons.delete_outline,
                color: AarogyaColors.dangerText,
                size: 19,
              ),
              label: const Text(
                'Remove Profile',
                style: TextStyle(color: AarogyaColors.dangerText),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AarogyaColors.dangerText),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13.5, color: AarogyaColors.grey),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AarogyaColors.dark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FamilyMemberFormScreen extends StatefulWidget {
  final FamilyMemberModel? existing;

  const FamilyMemberFormScreen({super.key, this.existing});

  @override
  State<FamilyMemberFormScreen> createState() => _FamilyMemberFormScreenState();
}

class _FamilyMemberFormScreenState extends State<FamilyMemberFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _ageController;
  late final TextEditingController _phoneController;
  late final TextEditingController _allergiesController;
  late final TextEditingController _conditionsController;
  late final TextEditingController _notesController;

  String _relation = 'Mother';
  String _gender = 'Female';
  String _bloodGroup = 'O+';

  static const List<String> _relations = [
    'Mother',
    'Father',
    'Spouse',
    'Child',
    'Sister',
    'Brother',
    'Grandparent',
    'Other',
  ];

  static const List<String> _genders = ['Female', 'Male', 'Other'];
  static const List<String> _bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameController = TextEditingController(text: e?.fullName ?? '');
    _ageController = TextEditingController(text: e != null ? '${e.age}' : '');
    _phoneController = TextEditingController(text: e?.phone ?? '');
    _allergiesController =
        TextEditingController(text: e?.allergies ?? 'None reported');
    _conditionsController =
        TextEditingController(text: e?.chronicConditions ?? 'None');
    _notesController = TextEditingController(text: e?.emergencyNotes ?? '');
    if (e != null) {
      if (_relations.contains(e.relation)) _relation = e.relation;
      if (_genders.contains(e.gender)) _gender = e.gender;
      if (_bloodGroups.contains(e.bloodGroup)) _bloodGroup = e.bloodGroup;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _phoneController.dispose();
    _allergiesController.dispose();
    _conditionsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  InputDecoration _decoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AarogyaColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AarogyaColors.teal, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AarogyaColors.dangerText),
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final state = context.read<AppStateViewModel>();
    final age = int.tryParse(_ageController.text.trim()) ?? 25;

    final member = FamilyMemberModel(
      id: widget.existing?.id ?? 'fam_${DateTime.now().millisecondsSinceEpoch}',
      fullName: _nameController.text.trim(),
      relation: _relation,
      age: age,
      gender: _gender,
      bloodGroup: _bloodGroup,
      phone: _phoneController.text.trim(),
      allergies: _allergiesController.text.trim().isEmpty
          ? 'None reported'
          : _allergiesController.text.trim(),
      chronicConditions: _conditionsController.text.trim().isEmpty
          ? 'None'
          : _conditionsController.text.trim(),
      emergencyNotes: _notesController.text.trim(),
    );

    if (widget.existing == null) {
      state.addFamilyMember(member);
    } else {
      state.updateFamilyMember(member);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.existing == null
              ? '${member.fullName} added to Family Care'
              : '${member.fullName} updated',
        ),
      ),
    );
    Navigator.pop(context, member);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;
    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          isEditing ? 'Edit Family Member' : 'Add Family Member',
          style: const TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: _decoration('Full Name'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter full name' : null,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _relation,
                    decoration: _decoration('Relation'),
                    items: _relations
                        .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _relation = v);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _ageController,
                    keyboardType: TextInputType.number,
                    decoration: _decoration('Age'),
                    validator: (v) {
                      final n = int.tryParse(v?.trim() ?? '');
                      if (n == null || n < 0 || n > 120) {
                        return 'Valid age';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _gender,
                    decoration: _decoration('Gender'),
                    items: _genders
                        .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _gender = v);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _bloodGroup,
                    decoration: _decoration('Blood Group'),
                    items: _bloodGroups
                        .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _bloodGroup = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: _decoration('Phone Number (optional)'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _allergiesController,
              decoration: _decoration('Known Allergies'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _conditionsController,
              decoration: _decoration('Chronic / Ongoing Conditions'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _notesController,
              maxLines: 2,
              decoration: _decoration('Care / Emergency Notes (optional)'),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AarogyaColors.teal,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  isEditing ? 'Save Changes' : 'Add Family Member',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
