import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/features/information_security/security_demo.dart';
import 'package:aarogya/features/privacy_consent/consent_screen.dart';
import 'package:aarogya/features/privacy_consent/privacy_policy_screen.dart';
import 'package:aarogya/model/app_role.dart';
import 'package:aarogya/view/authentication/login_screen.dart';
import 'package:aarogya/view/doctor/doctor_profile_view.dart';
import 'package:aarogya/view/patient/patient_profile_view.dart';
import 'package:aarogya/view/patient/wellness/wellness_support_screens.dart';
import 'package:aarogya/view/shared/notifications_screen.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'aarogya_theme.dart';

Future<void> confirmAndLogout(BuildContext context) async {
  final shouldLogout = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: const Text(
        'Log out?',
        style: TextStyle(
          color: AarogyaColors.dark,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: const Text(
        'You will need to log in again to access your Aarogya dashboard.',
        style: TextStyle(color: AarogyaColors.grey),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text(
            'Cancel',
            style: TextStyle(color: AarogyaColors.grey),
          ),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          style: ElevatedButton.styleFrom(
            backgroundColor: AarogyaColors.teal,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text('Log out'),
        ),
      ],
    ),
  );

  if (shouldLogout == true && context.mounted) {
    context.read<AppStateViewModel>().logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _showChangePasswordDialog(BuildContext context) {
    final currentController = TextEditingController();
    final newController = TextEditingController();
    final confirmController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Change Password',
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
                  controller: currentController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Current Password',
                    border: OutlineInputBorder(),
                  ),
                  validator: (val) => (val == null || val.isEmpty)
                      ? 'Enter current password'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: newController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'New Password',
                    border: OutlineInputBorder(),
                  ),
                  validator: (val) {
                    if (val == null || val.length < 6) {
                      return 'Minimum 6 characters required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: confirmController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Confirm New Password',
                    border: OutlineInputBorder(),
                  ),
                  validator: (val) => val != newController.text
                      ? 'Passwords do not match'
                      : null,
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
              final state = context.read<AppStateViewModel>();
              final user = state.currentUser;
              if (user != null && currentController.text != user.password) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Current password is incorrect'),
                  ),
                );
                return;
              }
              if (user != null) {
                state.resetPasswordForIdentifier(
                  user.email,
                  newController.text,
                );
              }
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Password updated successfully'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AarogyaColors.teal,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showOptionPicker({
    required BuildContext context,
    required String title,
    required List<String> options,
    required String current,
    required ValueChanged<String> onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetCtx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AarogyaColors.border,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AarogyaColors.dark,
                ),
              ),
              const SizedBox(height: 10),
              ...options.map(
                (opt) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    opt,
                    style: TextStyle(
                      fontWeight: opt == current
                          ? FontWeight.bold
                          : FontWeight.w500,
                      color: opt == current
                          ? AarogyaColors.teal
                          : AarogyaColors.dark,
                    ),
                  ),
                  trailing: opt == current
                      ? const Icon(Icons.check_circle, color: AarogyaColors.teal)
                      : null,
                  onTap: () {
                    onSelected(opt);
                    Navigator.pop(sheetCtx);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showInfoDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          title,
          style: const TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          message,
          style: const TextStyle(color: AarogyaColors.grey, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(
              'Close',
              style: TextStyle(color: AarogyaColors.blue),
            ),
          ),
        ],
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
          'Settings',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      body: Consumer<AppStateViewModel>(
        builder: (context, state, _) {
          final role = state.currentRole ?? AppRole.patient;
          final user = state.currentUser;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _sectionTitle('Account & Personal Information'),
              const SizedBox(height: 10),
              _cardGroup(
                children: [
                    ListTile(
                      leading: _iconBadge(
                        Icons.person_outline,
                        AarogyaColors.teal,
                        AarogyaColors.lightTeal,
                      ),
                      title: const Text(
                        'Personal Information',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: Text(
                        user != null
                            ? '${user.fullName} · ${user.email}'
                            : 'Manage profile & contact details',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => role == AppRole.doctor
                                ? const EditDoctorProfileScreen()
                                : const EditPatientProfileScreen(),
                          ),
                        );
                      },
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    ListTile(
                      leading: _iconBadge(
                        Icons.lock_outline,
                        AarogyaColors.blue,
                        AarogyaColors.lightBlue,
                      ),
                      title: const Text(
                        'Change Password',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
                      onTap: () => _showChangePasswordDialog(context),
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    SwitchListTile(
                      secondary: _iconBadge(
                        Icons.fingerprint,
                        AarogyaColors.teal,
                        AarogyaColors.lightTeal,
                      ),
                      value: state.biometricLockEnabled,
                      activeThumbColor: AarogyaColors.teal,
                      title: const Text(
                        'App Lock Preference',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Require confirmation on app resume',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      onChanged: state.setBiometricLock,
                    ),
                    if (role == AppRole.patient) ...[
                      const Divider(height: 1, color: AarogyaColors.border),
                      ListTile(
                        leading: _iconBadge(
                          Icons.emergency_outlined,
                          AarogyaColors.dangerText,
                          AarogyaColors.dangerBg,
                        ),
                        title: const Text(
                          'Emergency Contacts',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AarogyaColors.dark,
                          ),
                        ),
                        subtitle: Text(
                          '${state.emergencyContacts.length} contacts configured',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AarogyaColors.grey,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.chevron_right,
                          color: AarogyaColors.grey,
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const EmergencyContactsScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              const SizedBox(height: 22),
              _sectionTitle('Privacy & Information Security'),
              const SizedBox(height: 10),
              _cardGroup(
                children: [
                    ListTile(
                      leading: _iconBadge(
                        Icons.verified_user_outlined,
                        AarogyaColors.teal,
                        AarogyaColors.lightTeal,
                      ),
                      title: const Text(
                        'Consent & Privacy Settings',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Manage permissions and view consent history',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ConsentScreen(),
                          ),
                        );
                      },
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    ListTile(
                      leading: _iconBadge(
                        Icons.security_outlined,
                        AarogyaColors.blue,
                        AarogyaColors.lightBlue,
                      ),
                      title: const Text(
                        'Information Access & Record Security',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Authorized access status & audit log',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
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
                    ListTile(
                      leading: _iconBadge(
                        Icons.privacy_tip_outlined,
                        AarogyaColors.blue,
                        AarogyaColors.lightBlue,
                      ),
                      title: const Text(
                        'Privacy Policy',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'How Aarogya protects your health records',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PrivacyPolicyScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              const SizedBox(height: 22),
              _sectionTitle('Notifications & Alerts'),
              const SizedBox(height: 10),
              _cardGroup(
                children: [
                    ListTile(
                      leading: _iconBadge(
                        Icons.notifications_none_rounded,
                        AarogyaColors.blue,
                        AarogyaColors.lightBlue,
                      ),
                      title: const Text(
                        'Notification Center',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: Text(
                        '${state.unreadCountFor(role)} unread notifications',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => NotificationsScreen(role: role),
                          ),
                        );
                      },
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    SwitchListTile(
                      value: state.appointmentRemindersEnabled,
                      activeThumbColor: AarogyaColors.teal,
                      title: const Text(
                        'Appointment Reminders',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Confirmations, reminders, and schedule updates',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      onChanged: state.setAppointmentReminders,
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    SwitchListTile(
                      value: state.queueAlertsEnabled,
                      activeThumbColor: AarogyaColors.teal,
                      title: const Text(
                        'Queue & Turn Alerts',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Notify when your clinic token is approaching',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      onChanged: state.setQueueAlertsEnabled,
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    SwitchListTile(
                      value: state.medicationRemindersEnabled,
                      activeThumbColor: AarogyaColors.teal,
                      title: const Text(
                        'Medication Reminders',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Daily dosage alerts for scheduled medicines',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      onChanged: state.setMedicationRemindersEnabled,
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    SwitchListTile(
                      value: state.paymentAlertsEnabled,
                      activeThumbColor: AarogyaColors.teal,
                      title: const Text(
                        'Payment & Receipt Alerts',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Digital receipts and refund status updates',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      onChanged: state.setPaymentAlertsEnabled,
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    SwitchListTile(
                      value: state.promotionalNotificationsEnabled,
                      activeThumbColor: AarogyaColors.teal,
                      title: const Text(
                        'Health Tips & Updates',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Seasonal health advisories and app updates',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      onChanged: state.setPromotionalNotifications,
                    ),
                  ],
                ),
              const SizedBox(height: 22),
              _sectionTitle('Language, Appearance & Accessibility'),
              const SizedBox(height: 10),
              _cardGroup(
                children: [
                    ListTile(
                      leading: _iconBadge(
                        Icons.language_outlined,
                        AarogyaColors.blue,
                        AarogyaColors.lightBlue,
                      ),
                      title: const Text(
                        'App Language',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: Text(
                        state.selectedLanguage,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.teal,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
                      onTap: () => _showOptionPicker(
                        context: context,
                        title: 'Select Language',
                        options: const ['English', 'नेपाली (Nepali)'],
                        current: state.selectedLanguage,
                        onSelected: (lang) {
                          state.setSelectedLanguage(lang);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Language preference set to $lang'),
                            ),
                          );
                        },
                      ),
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    ListTile(
                      leading: _iconBadge(
                        Icons.tune_outlined,
                        AarogyaColors.teal,
                        AarogyaColors.lightTeal,
                      ),
                      title: const Text(
                        'Appearance Density',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: Text(
                        '${state.appearanceDensity} layout · Aarogya Classic palette',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
                      onTap: () => _showOptionPicker(
                        context: context,
                        title: 'Appearance Density',
                        options: const ['Standard', 'Comfortable', 'Compact'],
                        current: state.appearanceDensity,
                        onSelected: state.setAppearanceDensity,
                      ),
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    SwitchListTile(
                      value: state.largeTextEnabled,
                      activeThumbColor: AarogyaColors.teal,
                      title: const Text(
                        'Larger Text Preference',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Increase readability for prescriptions & labels',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      onChanged: state.setLargeTextEnabled,
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    SwitchListTile(
                      value: state.highContrastBordersEnabled,
                      activeThumbColor: AarogyaColors.teal,
                      title: const Text(
                        'High-Contrast Outlines',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Emphasize card and button borders for clarity',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      onChanged: state.setHighContrastBordersEnabled,
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    SwitchListTile(
                      value: state.reducedMotionEnabled,
                      activeThumbColor: AarogyaColors.teal,
                      title: const Text(
                        'Reduce Motion',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Minimize non-essential transitions',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      onChanged: state.setReducedMotionEnabled,
                    ),
                  ],
                ),
              const SizedBox(height: 22),
              _sectionTitle('Support & About'),
              const SizedBox(height: 10),
              _cardGroup(
                children: [
                    ListTile(
                      leading: _iconBadge(
                        Icons.help_outline,
                        AarogyaColors.teal,
                        AarogyaColors.lightTeal,
                      ),
                      title: const Text(
                        'Help & Support',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'FAQs, helpline, and appointment assistance',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
                      onTap: () => _showInfoDialog(
                        context,
                        'Help & Support',
                        'Need assistance with appointments, digital receipts, or your account?\n\n'
                            'Support Email: support@aarogya.com.np\n'
                            'Helpline: +977 01-5550199 (7 AM – 9 PM)\n'
                            'Emergency Ambulance (Nepal): 102',
                      ),
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
                    ListTile(
                      leading: _iconBadge(
                        Icons.info_outline,
                        AarogyaColors.blue,
                        AarogyaColors.lightBlue,
                      ),
                      title: const Text(
                        'About Aarogya',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      subtitle: const Text(
                        'Version 1.0.0 · Nepal Healthcare Companion',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
                      onTap: () => _showInfoDialog(
                        context,
                        'About Aarogya',
                        'Aarogya connects patients and doctors across Nepal with appointment scheduling, digital queues, medical records, wellness tools, and privacy-first consent controls.\n\nVersion 1.0.0',
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () => confirmAndLogout(context),
                  icon:
                      const Icon(Icons.logout, color: AarogyaColors.dangerText),
                  label: const Text(
                    'Log Out',
                    style: TextStyle(
                      color: AarogyaColors.dangerText,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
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
              const SizedBox(height: 20),
            ],
          );
        },
      ),
    );
  }

  Widget _cardGroup({required List<Widget> children}) {
    return Container(
      decoration: aarogyaCardDecoration(),
      child: Material(
        color: Colors.transparent,
        child: Column(children: children),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: AarogyaColors.dark,
      ),
    );
  }

  Widget _iconBadge(IconData icon, Color fg, Color bg) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: fg, size: 21),
    );
  }
}
