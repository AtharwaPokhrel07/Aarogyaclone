import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/features/information_security/security_demo.dart';
import 'package:aarogya/features/privacy_consent/consent_screen.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/view/shared/settings_screen.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class DoctorProfileView extends StatelessWidget {
  final ValueChanged<int>? onSwitchTab;

  const DoctorProfileView({super.key, this.onSwitchTab});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();
    final user = state.currentUser;
    final doc = state.currentDoctorProfile;

    if (doc == null) {
      return const Center(child: Text('Doctor profile unavailable'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Doctor Profile',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Settings',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SettingsScreen()),
                  );
                },
                icon: const Icon(
                  Icons.settings_outlined,
                  color: AarogyaColors.dark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 68,
                      height: 68,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AarogyaColors.lightBlue,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Image.asset(
                        doc.image,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => const Icon(
                          Icons.medical_services_outlined,
                          size: 36,
                          color: AarogyaColors.blue,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            doc.name,
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            doc.specialty,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AarogyaColors.teal,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            user?.email ?? 'doctor@aarogya.com',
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
                const Divider(height: 1, color: AarogyaColors.border),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _miniMetric('Rating', '${doc.rating} ★'),
                    _miniMetric('Reviews', '${doc.reviews}'),
                    _miniMetric('Fee', 'NPR ${doc.formattedFee}'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Professional Credentials',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const EditDoctorProfileScreen(),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.edit_outlined,
                        size: 16,
                        color: AarogyaColors.teal,
                      ),
                      label: const Text(
                        'Edit',
                        style: TextStyle(
                          color: AarogyaColors.teal,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _row('Qualification', doc.qualification),
                _row('NMC Reg. No.', doc.nmcNumber),
                _row('Experience', doc.experience),
                _row('Department', doc.category),
                _row('Hospital', doc.hospital),
                _row('City', doc.city),
                _row('Contact Phone', user?.phone ?? '+977 9851000002'),
                _row('Working Hours', doc.workingHoursLabel),
                const SizedBox(height: 6),
                const Text(
                  'Professional Bio',
                  style: TextStyle(
                    fontSize: 13,
                    color: AarogyaColors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  doc.bio,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: AarogyaColors.dark,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: aarogyaCardDecoration(),
            child: Column(
              children: [
                _menuTile(
                  icon: Icons.event_note_outlined,
                  fg: AarogyaColors.blue,
                  bg: AarogyaColors.lightBlue,
                  title: 'Appointment Requests',
                  onTap: () => onSwitchTab?.call(1),
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.schedule_outlined,
                  fg: AarogyaColors.teal,
                  bg: AarogyaColors.lightTeal,
                  title: 'Manage Availability',
                  onTap: () => onSwitchTab?.call(2),
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.verified_user_outlined,
                  fg: AarogyaColors.teal,
                  bg: AarogyaColors.lightTeal,
                  title: 'Authorized Record Access',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SecurityDemoScreen(),
                      ),
                    );
                  },
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.privacy_tip_outlined,
                  fg: AarogyaColors.blue,
                  bg: AarogyaColors.lightBlue,
                  title: 'Privacy & Consent Controls',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ConsentScreen()),
                    );
                  },
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.settings_outlined,
                  fg: AarogyaColors.blue,
                  bg: AarogyaColors.lightBlue,
                  title: 'Settings & Preferences',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SettingsScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton.icon(
              onPressed: () => confirmAndLogout(context),
              icon: const Icon(Icons.logout, color: AarogyaColors.dangerText),
              label: const Text(
                'Log Out',
                style: TextStyle(
                  color: AarogyaColors.dangerText,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                side: const BorderSide(color: AarogyaColors.dangerText),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniMetric(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: AarogyaColors.grey),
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
            width: 115,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13.5,
                color: AarogyaColors.grey,
              ),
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

  Widget _menuTile({
    required IconData icon,
    required Color fg,
    required Color bg,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: fg, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AarogyaColors.dark,
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: AarogyaColors.grey),
        onTap: onTap,
      ),
    );
  }
}

class EditDoctorProfileScreen extends StatefulWidget {
  const EditDoctorProfileScreen({super.key});

  @override
  State<EditDoctorProfileScreen> createState() =>
      _EditDoctorProfileScreenState();
}

class _EditDoctorProfileScreenState extends State<EditDoctorProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _specialtyController;
  late final TextEditingController _qualificationController;
  late final TextEditingController _experienceController;
  late final TextEditingController _nmcController;
  late final TextEditingController _hospitalController;
  late final TextEditingController _cityController;
  late final TextEditingController _phoneController;
  late final TextEditingController _feeController;
  late final TextEditingController _bioController;
  String _selectedCategory = 'General';

  static const List<String> _categories = [
    'Cardiology',
    'Dermatology',
    'Neurology',
    'General',
    'Pediatrics',
    'Orthopedics',
    'Gynecology',
    'ENT',
    'Ophthalmology',
    'Psychiatry',
    'Gastroenterology',
    'Pulmonology',
    'Dentistry',
  ];

  @override
  void initState() {
    super.initState();
    final state = context.read<AppStateViewModel>();
    final doc = state.currentDoctorProfile;
    _nameController = TextEditingController(text: doc?.name ?? '');
    _specialtyController = TextEditingController(text: doc?.specialty ?? '');
    _qualificationController =
        TextEditingController(text: doc?.qualification ?? '');
    _experienceController = TextEditingController(text: doc?.experience ?? '');
    _nmcController = TextEditingController(text: doc?.nmcNumber ?? '');
    _hospitalController = TextEditingController(text: doc?.hospital ?? '');
    _cityController = TextEditingController(text: doc?.city ?? 'Kathmandu');
    _phoneController =
        TextEditingController(text: state.currentUser?.phone ?? '9851000002');
    _feeController = TextEditingController(text: '${doc?.fee ?? 1000}');
    _bioController = TextEditingController(text: doc?.bio ?? '');
    _selectedCategory = _categories.contains(doc?.category)
        ? doc!.category
        : 'General';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _specialtyController.dispose();
    _qualificationController.dispose();
    _experienceController.dispose();
    _nmcController.dispose();
    _hospitalController.dispose();
    _cityController.dispose();
    _phoneController.dispose();
    _feeController.dispose();
    _bioController.dispose();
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
    final doc = state.currentDoctorProfile;
    if (doc == null) return;

    state.updateDoctorProfile(
      doctorId: doc.id,
      name: _nameController.text,
      specialty: _specialtyController.text,
      category: _selectedCategory,
      qualification: _qualificationController.text,
      experience: _experienceController.text,
      nmcNumber: _nmcController.text,
      hospital: _hospitalController.text,
      city: _cityController.text,
      fee: int.tryParse(_feeController.text.trim()) ?? doc.fee,
      bio: _bioController.text,
      phone: _phoneController.text,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Professional profile updated')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Edit Professional Profile',
          style: TextStyle(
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
              decoration: _decoration('Doctor Display Name'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _specialtyController,
              decoration: _decoration('Specialty Title (e.g. Cardiologist)'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              decoration: _decoration('Department Category'),
              items: _categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _selectedCategory = v);
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _qualificationController,
              decoration: _decoration('Qualification (e.g. MBBS, MD)'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _nmcController,
                    decoration: _decoration('NMC Reg. No.'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _experienceController,
                    decoration: _decoration('Experience'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _hospitalController,
              decoration: _decoration('Hospital / Clinic'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _cityController,
                    decoration: _decoration('City'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _feeController,
                    keyboardType: TextInputType.number,
                    decoration: _decoration('Fee (NPR)'),
                    validator: (v) {
                      final n = int.tryParse(v?.trim() ?? '');
                      if (n == null || n < 100) return 'Min NPR 100';
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: _decoration('Contact Phone'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _bioController,
              maxLines: 4,
              decoration: _decoration('Professional Bio'),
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
                child: const Text(
                  'Save Professional Profile',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
