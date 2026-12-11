import 'package:aarogya/model/app_role.dart';

enum SecurityPermission {
  viewOwnRecords,
  viewAssignedPatientRecords,
  managePrescriptions,
  exportMedicalRecords,
  manageConsent,
  viewAuditLog;

  String get title => switch (this) {
        SecurityPermission.viewOwnRecords => 'View Personal Medical Records',
        SecurityPermission.viewAssignedPatientRecords =>
          'View Assigned Patient Records',
        SecurityPermission.managePrescriptions =>
          'Manage Clinical Notes & Prescriptions',
        SecurityPermission.exportMedicalRecords => 'Export & Share Records',
        SecurityPermission.manageConsent => 'Manage Privacy & Data Consent',
        SecurityPermission.viewAuditLog => 'View Record Access Audit Log',
      };

  String get description => switch (this) {
        SecurityPermission.viewOwnRecords =>
          'Read personal prescriptions, lab reports, and uploaded documents.',
        SecurityPermission.viewAssignedPatientRecords =>
          'Doctors may only inspect records of patients with active consultations.',
        SecurityPermission.managePrescriptions =>
          'Add clinical notes and follow-up guidance for assigned visits.',
        SecurityPermission.exportMedicalRecords =>
          'Download or share encrypted summaries with authorized clinics.',
        SecurityPermission.manageConsent =>
          'Grant, review, or revoke healthcare data sharing permissions.',
        SecurityPermission.viewAuditLog =>
          'Track who accessed protected health information and when.',
      };
}

class AccessContext {
  final String userId;
  final AppRole role;
  final String? targetPatientId;
  final bool hasPatientConsent;

  const AccessContext({
    required this.userId,
    required this.role,
    this.targetPatientId,
    this.hasPatientConsent = true,
  });
}

class AccessControl {
  const AccessControl._();

  static Set<SecurityPermission> permissionsForRole(AppRole role) {
    return switch (role) {
      AppRole.patient => {
          SecurityPermission.viewOwnRecords,
          SecurityPermission.exportMedicalRecords,
          SecurityPermission.manageConsent,
          SecurityPermission.viewAuditLog,
        },
      AppRole.doctor => {
          SecurityPermission.viewAssignedPatientRecords,
          SecurityPermission.managePrescriptions,
          SecurityPermission.viewAuditLog,
        },
    };
  }

  static bool isAuthorized({
    required AccessContext context,
    required SecurityPermission permission,
  }) {
    final allowedForRole = permissionsForRole(context.role);
    if (!allowedForRole.contains(permission)) {
      return false;
    }

    if (permission == SecurityPermission.viewOwnRecords &&
        context.targetPatientId != null &&
        context.targetPatientId != context.userId) {
      return false;
    }

    if (permission == SecurityPermission.viewAssignedPatientRecords &&
        !context.hasPatientConsent) {
      return false;
    }

    return true;
  }
}
