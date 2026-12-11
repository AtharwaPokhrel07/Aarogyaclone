import 'package:aarogya/model/app_role.dart';
import 'access_control.dart';
import 'secure_record_store.dart';

class RecordAccessAuditEntry {
  final String id;
  final String actorName;
  final AppRole actorRole;
  final String recordTitle;
  final bool granted;
  final String reason;
  final DateTime timestamp;

  const RecordAccessAuditEntry({
    required this.id,
    required this.actorName,
    required this.actorRole,
    required this.recordTitle,
    required this.granted,
    required this.reason,
    required this.timestamp,
  });
}

class DecryptedPatientRecord {
  final SecureRecordEntry metadata;
  final String plainText;

  const DecryptedPatientRecord({
    required this.metadata,
    required this.plainText,
  });
}

class PatientRecordService {
  PatientRecordService._();

  static final PatientRecordService instance = PatientRecordService._();

  final SecureRecordStore _store = SecureRecordStore.instance;
  final List<RecordAccessAuditEntry> _auditLog = [
    RecordAccessAuditEntry(
      id: 'aud_1',
      actorName: 'Aarav Adhikari',
      actorRole: AppRole.patient,
      recordTitle: 'Cardiology Summary & ECG Baseline',
      granted: true,
      reason: 'Owner access verified',
      timestamp: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    RecordAccessAuditEntry(
      id: 'aud_2',
      actorName: 'Dr. Sandeep Kunwar',
      actorRole: AppRole.doctor,
      recordTitle: 'Hematology & Lipid Diagnostics',
      granted: true,
      reason: 'Assigned specialist with active patient consent',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  List<RecordAccessAuditEntry> get auditLog => List.unmodifiable(_auditLog);

  List<DecryptedPatientRecord> fetchAuthorizedRecords({
    required AccessContext accessContext,
    required String actorName,
    required String patientId,
  }) {
    _store.ensureSeeded();
    final requiredPermission = accessContext.role == AppRole.doctor
        ? SecurityPermission.viewAssignedPatientRecords
        : SecurityPermission.viewOwnRecords;

    final allowed = AccessControl.isAuthorized(
      context: AccessContext(
        userId: accessContext.userId,
        role: accessContext.role,
        targetPatientId: patientId,
        hasPatientConsent: accessContext.hasPatientConsent,
      ),
      permission: requiredPermission,
    );

    if (!allowed) {
      _auditLog.insert(
        0,
        RecordAccessAuditEntry(
          id: 'aud_${DateTime.now().millisecondsSinceEpoch}',
          actorName: actorName,
          actorRole: accessContext.role,
          recordTitle: 'Patient Records ($patientId)',
          granted: false,
          reason: accessContext.hasPatientConsent
              ? 'Role or ownership check failed'
              : 'Patient consent revoked',
          timestamp: DateTime.now(),
        ),
      );
      return const [];
    }

    final records = _store.listForPatient(patientId);
    _auditLog.insert(
      0,
      RecordAccessAuditEntry(
        id: 'aud_${DateTime.now().millisecondsSinceEpoch}',
        actorName: actorName,
        actorRole: accessContext.role,
        recordTitle: records.isEmpty
            ? 'Patient Records ($patientId)'
            : records.first.title,
        granted: true,
        reason: 'Authorized ${accessContext.role.displayName} session',
        timestamp: DateTime.now(),
      ),
    );

    return records
        .map(
          (entry) => DecryptedPatientRecord(
            metadata: entry,
            plainText: _store.decodePayload(entry),
          ),
        )
        .toList();
  }
}
