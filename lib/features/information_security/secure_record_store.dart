import 'dart:convert';

class SecureRecordEntry {
  final String recordId;
  final String patientId;
  final String title;
  final String category;
  final String encodedPayload;
  final DateTime updatedAt;
  final String checksum;

  const SecureRecordEntry({
    required this.recordId,
    required this.patientId,
    required this.title,
    required this.category,
    required this.encodedPayload,
    required this.updatedAt,
    required this.checksum,
  });
}

/// Frontend demonstration store simulating encrypted-at-rest medical records.
/// Structured so platform secure storage / backend KMS can replace it cleanly.
class SecureRecordStore {
  SecureRecordStore._();

  static final SecureRecordStore instance = SecureRecordStore._();

  final Map<String, SecureRecordEntry> _entries = {};
  bool _seeded = false;

  void ensureSeeded() {
    if (_seeded) return;
    _seeded = true;
    saveRecord(
      recordId: 'sec_rec_1',
      patientId: 'pat_1',
      title: 'Cardiology Summary & ECG Baseline',
      category: 'Clinical Summary',
      plainContent:
          'Blood Pressure: 126/82 mmHg. Normal sinus rhythm on 12-lead ECG. '
          'Medication: Amlodipine 5 mg OD. Allergies: Penicillin.',
    );
    saveRecord(
      recordId: 'sec_rec_2',
      patientId: 'pat_1',
      title: 'Hematology & Lipid Diagnostics',
      category: 'Lab Report',
      plainContent:
          'Hemoglobin 14.6 g/dL (Normal), Total Cholesterol 208 mg/dL, '
          'LDL 134 mg/dL (Borderline high). Follow-up advised in 3 months.',
    );
    saveRecord(
      recordId: 'sec_rec_3',
      patientId: 'pat_2',
      title: 'Outpatient Cardiac Evaluation',
      category: 'Consultation Record',
      plainContent:
          'Patient reports mild exertional chest tightness. Baseline vitals stable. '
          'Recommended resting ECG and lipid screening.',
    );
  }

  SecureRecordEntry saveRecord({
    required String recordId,
    required String patientId,
    required String title,
    required String category,
    required String plainContent,
  }) {
    final encoded = base64Encode(utf8.encode(plainContent));
    final checksum =
        'SHA256-${encoded.length.toString().padLeft(4, '0')}-${recordId.toUpperCase()}';
    final entry = SecureRecordEntry(
      recordId: recordId,
      patientId: patientId,
      title: title,
      category: category,
      encodedPayload: encoded,
      updatedAt: DateTime.now(),
      checksum: checksum,
    );
    _entries[recordId] = entry;
    return entry;
  }

  List<SecureRecordEntry> listForPatient(String patientId) {
    ensureSeeded();
    return _entries.values
        .where((entry) => entry.patientId == patientId)
        .toList();
  }

  List<SecureRecordEntry> listAll() {
    ensureSeeded();
    return _entries.values.toList();
  }

  String decodePayload(SecureRecordEntry entry) {
    try {
      return utf8.decode(base64Decode(entry.encodedPayload));
    } catch (_) {
      return 'Unable to decode protected record payload.';
    }
  }
}
