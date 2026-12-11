import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/features/privacy_consent/consent_repository.dart';
import 'package:aarogya/features/privacy_consent/consent_screen.dart';
import 'package:aarogya/model/app_role.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'access_control.dart';
import 'authorized_only.dart';
import 'patient_record_service.dart';

class SecurityDemoScreen extends StatefulWidget {
  final String? targetPatientId;
  final String? targetPatientName;

  const SecurityDemoScreen({
    super.key,
    this.targetPatientId,
    this.targetPatientName,
  });

  @override
  State<SecurityDemoScreen> createState() => _SecurityDemoScreenState();
}

class _SecurityDemoScreenState extends State<SecurityDemoScreen> {
  final PatientRecordService _recordService = PatientRecordService.instance;
  final ConsentRepository _consentRepo = ConsentRepository.instance;
  List<DecryptedPatientRecord> _loadedRecords = const [];
  bool _hasLoadedOnce = false;

  void _loadRecords(AccessContext ctx, String actorName, String patientId) {
    final records = _recordService.fetchAuthorizedRecords(
      accessContext: ctx,
      actorName: actorName,
      patientId: patientId,
    );
    setState(() {
      _loadedRecords = records;
      _hasLoadedOnce = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppStateViewModel>().currentUser;
    final role = user?.role ?? AppRole.patient;
    final userId = user?.id ?? 'pat_1';
    final actorName = user?.fullName ?? 'Aarav Adhikari';
    final targetPatientId = widget.targetPatientId ??
        (role == AppRole.patient ? userId : 'pat_1');
    final hasConsent = _consentRepo.doctorRecordSharingEnabled;

    final accessContext = AccessContext(
      userId: userId,
      role: role,
      targetPatientId: targetPatientId,
      hasPatientConsent: role == AppRole.patient ? true : hasConsent,
    );

    final requiredPermission = role == AppRole.doctor
        ? SecurityPermission.viewAssignedPatientRecords
        : SecurityPermission.viewOwnRecords;

    final rolePermissions = AccessControl.permissionsForRole(role);
    final auditEntries = _recordService.auditLog;

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Information Security & Access',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 19,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: AarogyaColors.lightTeal,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.shield_outlined,
                        color: AarogyaColors.teal,
                        size: 25,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Medical Record Access Status',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Signed in as $actorName (${role.displayName})',
                            style: const TextStyle(
                              fontSize: 13,
                              color: AarogyaColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: hasConsent
                            ? AarogyaColors.lightTeal
                            : AarogyaColors.warningBg,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        hasConsent ? 'Protected' : 'Restricted',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: hasConsent
                              ? AarogyaColors.successText
                              : AarogyaColors.warningText,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Divider(height: 1, color: AarogyaColors.border),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _statusPill(
                        'Role Isolation',
                        'Active (${role.displayName})',
                        AarogyaColors.blue,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _statusPill(
                        'Doctor Sharing',
                        hasConsent ? 'Consent Active' : 'Paused',
                        hasConsent
                            ? AarogyaColors.successText
                            : AarogyaColors.warningText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Secure Patient Record Viewing',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          const SizedBox(height: 10),
          AuthorizedOnly(
            accessContext: accessContext,
            requiredPermission: requiredPermission,
            onRequestAccess: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ConsentScreen()),
              );
              if (mounted) setState(() {});
            },
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: aarogyaCardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.verified_outlined,
                        color: AarogyaColors.teal,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.targetPatientName != null
                              ? 'Authorized Vault: ${widget.targetPatientName}'
                              : 'Encrypted Patient Record Vault',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AarogyaColors.dark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Protected clinical summaries are decrypted only for verified sessions and logged in the access trail.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AarogyaColors.grey,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton.icon(
                      onPressed: () => _loadRecords(
                        accessContext,
                        actorName,
                        targetPatientId,
                      ),
                      icon: const Icon(Icons.lock_open_outlined, size: 18),
                      label: Text(
                        _hasLoadedOnce
                            ? 'Refresh Verified Records'
                            : 'Unlock & View Protected Records',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AarogyaColors.blue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  if (_hasLoadedOnce) ...[
                    const SizedBox(height: 14),
                    if (_loadedRecords.isEmpty)
                      const Text(
                        'No encrypted records available for this patient.',
                        style: TextStyle(
                          fontSize: 13,
                          color: AarogyaColors.grey,
                        ),
                      )
                    else
                      ..._loadedRecords.map(
                        (rec) => Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AarogyaColors.background,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AarogyaColors.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      rec.metadata.title,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: AarogyaColors.dark,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    rec.metadata.category,
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: AarogyaColors.teal,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                rec.plainText,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AarogyaColors.dark,
                                  height: 1.45,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Integrity Checksum: ${rec.metadata.checksum}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AarogyaColors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Information Access Permissions',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            decoration: aarogyaCardDecoration(),
            child: Material(
              color: Colors.transparent,
              child: Column(
                children: SecurityPermission.values.map((perm) {
                  final granted = rolePermissions.contains(perm);
                  return Column(
                    children: [
                      ListTile(
                        leading: Icon(
                          granted
                              ? Icons.check_circle_outline
                              : Icons.block_outlined,
                          color: granted
                              ? AarogyaColors.teal
                              : AarogyaColors.mutedIcon,
                        ),
                        title: Text(
                          perm.title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AarogyaColors.dark,
                          ),
                        ),
                        subtitle: Text(
                          perm.description,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AarogyaColors.grey,
                          ),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: granted
                                ? AarogyaColors.lightTeal
                                : AarogyaColors.background,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            granted ? 'Allowed' : 'Restricted',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: granted
                                  ? AarogyaColors.successText
                                  : AarogyaColors.grey,
                            ),
                          ),
                        ),
                      ),
                      if (perm != SecurityPermission.values.last)
                        const Divider(height: 1, color: AarogyaColors.border),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Recent Access Audit Trail',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
              ),
              TextButton(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ConsentScreen()),
                  );
                  if (mounted) setState(() {});
                },
                child: const Text(
                  'Consent Settings',
                  style: TextStyle(color: AarogyaColors.blue),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ...auditEntries.take(6).map(
                (entry) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: aarogyaCardDecoration(),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        entry.granted
                            ? Icons.verified_user_outlined
                            : Icons.gpp_bad_outlined,
                        color: entry.granted
                            ? AarogyaColors.teal
                            : AarogyaColors.dangerText,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              entry.recordTitle,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AarogyaColors.dark,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${entry.actorName} (${entry.actorRole.displayName}) · ${entry.reason}',
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AarogyaColors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _statusPill(String label, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AarogyaColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AarogyaColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11.5, color: AarogyaColors.grey),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}
