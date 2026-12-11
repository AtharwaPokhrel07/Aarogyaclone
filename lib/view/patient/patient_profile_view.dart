import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/features/privacy_consent/consent_screen.dart';
import 'package:aarogya/view/patient/doctor_reviews_screen.dart';
import 'package:aarogya/view/patient/family_management_screen.dart';
import 'package:aarogya/view/patient/payments_screen.dart';
import 'package:aarogya/view/patient/wellness/health_wellness_hub_screen.dart';
import 'package:aarogya/view/patient/wellness/wellness_support_screens.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/view/shared/settings_screen.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'find_hospitals_screen.dart';

class PatientProfileView extends StatelessWidget {
  final ValueChanged<int>? onSwitchTab;

  const PatientProfileView({super.key, this.onSwitchTab});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppStateViewModel>().currentUser;
    final fullName = user?.fullName ?? 'Aarav Adhikari';
    final email = user?.email ?? 'patient@aarogya.com';
    final phone = user?.phone ?? '9841000001';
    final bloodGroup = user?.bloodGroup ?? 'O+';
    final gender = user?.gender ?? 'Not specified';
    final dob = user?.dateOfBirth ?? 'Not specified';
    final address = user?.address ?? 'Kathmandu, Nepal';
    final allergies = user?.allergies ?? 'None reported';
    final emergency = (user?.emergencyContact.isNotEmpty ?? false)
        ? user!.emergencyContact
        : 'Not added';

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'My Profile',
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
            child: Row(
              children: [
                Container(
                  width: 66,
                  height: 66,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AarogyaColors.lightTeal,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Image.asset(
                    'assets/images/profile.png',
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.person_outline,
                      size: 36,
                      color: AarogyaColors.teal,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fullName,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        email,
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        phone,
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
                    bloodGroup,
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
                        'Personal & Health Info',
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
                            builder: (_) => const EditPatientProfileScreen(),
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
                _detailRow('Gender', gender),
                _detailRow('Date of Birth', dob),
                _detailRow('Address', address),
                _detailRow('Allergies', allergies),
                _detailRow('Emergency Contact', emergency),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: aarogyaCardDecoration(),
            child: Column(
              children: [
                _menuTile(
                  icon: Icons.calendar_today_outlined,
                  iconColor: AarogyaColors.blue,
                  iconBg: AarogyaColors.lightBlue,
                  title: 'My Appointments',
                  onTap: () => onSwitchTab?.call(1),
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.description_outlined,
                  iconColor: AarogyaColors.teal,
                  iconBg: AarogyaColors.lightTeal,
                  title: 'Medical Records & Medicines',
                  onTap: () => onSwitchTab?.call(2),
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.family_restroom_outlined,
                  iconColor: AarogyaColors.teal,
                  iconBg: AarogyaColors.lightTeal,
                  title: 'Family Care Profiles',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FamilyManagementScreen(),
                      ),
                    );
                  },
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.receipt_long_outlined,
                  iconColor: AarogyaColors.blue,
                  iconBg: AarogyaColors.lightBlue,
                  title: 'Payments & Receipts',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PaymentHistoryScreen(),
                      ),
                    );
                  },
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.self_improvement_outlined,
                  iconColor: AarogyaColors.teal,
                  iconBg: AarogyaColors.lightTeal,
                  title: 'Health & Wellness Hub',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HealthWellnessHubScreen(),
                      ),
                    );
                  },
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.star_outline_rounded,
                  iconColor: AarogyaColors.blue,
                  iconBg: AarogyaColors.lightBlue,
                  title: 'My Doctor Reviews',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const DoctorReviewsScreen(openMyHistory: true),
                      ),
                    );
                  },
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.emergency_outlined,
                  iconColor: AarogyaColors.dangerText,
                  iconBg: AarogyaColors.dangerBg,
                  title: 'Emergency Contacts',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EmergencyContactsScreen(),
                      ),
                    );
                  },
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.verified_user_outlined,
                  iconColor: AarogyaColors.teal,
                  iconBg: AarogyaColors.lightTeal,
                  title: 'Privacy & Consent Management',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ConsentScreen()),
                    );
                  },
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.local_hospital_outlined,
                  iconColor: AarogyaColors.blue,
                  iconBg: AarogyaColors.lightBlue,
                  title: 'Nearby Hospitals',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FindHospitalsScreen(),
                      ),
                    );
                  },
                ),
                const Divider(height: 1, color: AarogyaColors.border),
                _menuTile(
                  icon: Icons.settings_outlined,
                  iconColor: AarogyaColors.teal,
                  iconBg: AarogyaColors.lightTeal,
                  title: 'Settings & Preferences',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SettingsScreen(),
                      ),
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

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 135,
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
    required Color iconColor,
    required Color iconBg,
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
            color: iconBg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: 20),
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

class EditPatientProfileScreen extends StatefulWidget {
  const EditPatientProfileScreen({super.key});

  @override
  State<EditPatientProfileScreen> createState() =>
      _EditPatientProfileScreenState();
}

class _EditPatientProfileScreenState extends State<EditPatientProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _dobController;
  late final TextEditingController _addressController;
  late final TextEditingController _emergencyController;
  late final TextEditingController _allergiesController;

  String _selectedGender = 'Male';
  String _selectedBloodGroup = 'O+';

  static const List<String> _genders = [
    'Male',
    'Female',
    'Other',
    'Not specified',
  ];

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
    final user = context.read<AppStateViewModel>().currentUser;
    _firstNameController = TextEditingController(text: user?.firstName ?? '');
    _lastNameController = TextEditingController(text: user?.lastName ?? '');
    _phoneController = TextEditingController(text: user?.phone ?? '');
    _dobController = TextEditingController(text: user?.dateOfBirth ?? '');
    _addressController = TextEditingController(text: user?.address ?? '');
    _emergencyController =
        TextEditingController(text: user?.emergencyContact ?? '');
    _allergiesController = TextEditingController(text: user?.allergies ?? '');
    _selectedGender = _genders.contains(user?.gender)
        ? user!.gender
        : 'Not specified';
    _selectedBloodGroup = _bloodGroups.contains(user?.bloodGroup)
        ? user!.bloodGroup
        : 'O+';
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _addressController.dispose();
    _emergencyController.dispose();
    _allergiesController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AppStateViewModel>().updateCurrentAccountProfile(
          firstName: _firstNameController.text,
          lastName: _lastNameController.text,
          phone: _phoneController.text,
          gender: _selectedGender,
          dateOfBirth: _dobController.text,
          bloodGroup: _selectedBloodGroup,
          address: _addressController.text,
          emergencyContact: _emergencyController.text,
          allergies: _allergiesController.text,
        );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully')),
    );
    Navigator.pop(context);
  }

  InputDecoration _fieldDecoration(String label) {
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
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AarogyaColors.dangerText),
      ),
    );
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
          'Edit Profile',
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
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _firstNameController,
                    decoration: _fieldDecoration('First Name'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _lastNameController,
                    decoration: _fieldDecoration('Last Name'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: _fieldDecoration('Phone Number'),
              validator: (v) {
                final trimmed = v?.trim() ?? '';
                if (!RegExp(r'^\d{10}$').hasMatch(trimmed)) {
                  return 'Enter a valid 10-digit phone number';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedGender,
                    decoration: _fieldDecoration('Gender'),
                    items: _genders
                        .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _selectedGender = v);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedBloodGroup,
                    decoration: _fieldDecoration('Blood Group'),
                    items: _bloodGroups
                        .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _selectedBloodGroup = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _dobController,
              decoration: _fieldDecoration('Date of Birth (YYYY-MM-DD)'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _addressController,
              decoration: _fieldDecoration('Address'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _emergencyController,
              keyboardType: TextInputType.phone,
              decoration: _fieldDecoration('Emergency Contact'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _allergiesController,
              maxLines: 2,
              decoration: _fieldDecoration('Known Allergies'),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AarogyaColors.teal,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Save Changes',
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
