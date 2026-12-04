import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/view/authentication/login_screen.dart';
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
                  validator: (val) =>
                      (val == null || val.isEmpty) ? 'Enter current password' : null,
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
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                'Notifications & Alerts',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AarogyaColors.dark,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: aarogyaCardDecoration(),
                child: Column(
                  children: [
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
                        'Get notified before scheduled visits',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                      onChanged: state.setAppointmentReminders,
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
              ),
              const SizedBox(height: 22),
              const Text(
                'Account & Security',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AarogyaColors.dark,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: aarogyaCardDecoration(),
                child: Column(
                  children: [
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
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Support & About',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AarogyaColors.dark,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: aarogyaCardDecoration(),
                child: Column(
                  children: [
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
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
                      onTap: () => _showInfoDialog(
                        context,
                        'Privacy Policy',
                        'Aarogya protects your personal health information and ensures role-based separation between patient and doctor data.',
                      ),
                    ),
                    const Divider(height: 1, color: AarogyaColors.border),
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
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AarogyaColors.grey,
                      ),
                      onTap: () => _showInfoDialog(
                        context,
                        'Help & Support',
                        'Need assistance with appointments or your account?\n\nSupport Email: support@aarogya.com.np\nHelpline: +977 01-5550199 (7 AM – 9 PM)',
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
                        'Version 1.0.0',
                        style: TextStyle(
                          fontSize: 12,
                          color: AarogyaColors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () => confirmAndLogout(context),
                  icon: const Icon(Icons.logout, color: AarogyaColors.dangerText),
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
