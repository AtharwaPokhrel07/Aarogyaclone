class ConsentPreference {
  final String key;
  final String title;
  final String description;
  final bool isRequired;
  final bool isGranted;

  const ConsentPreference({
    required this.key,
    required this.title,
    required this.description,
    required this.isRequired,
    required this.isGranted,
  });

  ConsentPreference copyWith({bool? isGranted}) {
    return ConsentPreference(
      key: key,
      title: title,
      description: description,
      isRequired: isRequired,
      isGranted: isGranted ?? this.isGranted,
    );
  }
}

class ConsentHistoryEntry {
  final String id;
  final String consentTitle;
  final bool granted;
  final String timestampLabel;
  final String note;

  const ConsentHistoryEntry({
    required this.id,
    required this.consentTitle,
    required this.granted,
    required this.timestampLabel,
    required this.note,
  });
}

/// Frontend repository for managing healthcare privacy consents and history.
class ConsentRepository {
  ConsentRepository._();

  static final ConsentRepository instance = ConsentRepository._();

  final List<ConsentPreference> _preferences = [
    const ConsentPreference(
      key: 'core_healthcare_processing',
      title: 'Core Healthcare Service Processing',
      description:
          'Required to book doctor appointments, manage schedules, and display your clinical profile.',
      isRequired: true,
      isGranted: true,
    ),
    const ConsentPreference(
      key: 'doctor_record_sharing',
      title: 'Share Medical Records with Consulting Doctors',
      description:
          'Allows doctors with your confirmed appointment to view relevant prescriptions and lab summaries.',
      isRequired: false,
      isGranted: true,
    ),
    const ConsentPreference(
      key: 'family_record_coordination',
      title: 'Family Member Profile Coordination',
      description:
          'Enables booking appointments and storing allergy/blood-group profiles for family dependents.',
      isRequired: false,
      isGranted: true,
    ),
    const ConsentPreference(
      key: 'emergency_access',
      title: 'Emergency Contact Visibility',
      description:
          'Displays designated emergency contacts and blood group on your medical ID card.',
      isRequired: false,
      isGranted: true,
    ),
    const ConsentPreference(
      key: 'wellness_analytics',
      title: 'Personalized Wellness & Preventive Tips',
      description:
          'Uses your logged health measurements and lifestyle goals to highlight relevant articles.',
      isRequired: false,
      isGranted: false,
    ),
  ];

  final List<ConsentHistoryEntry> _history = [
    const ConsentHistoryEntry(
      id: 'ch_1',
      consentTitle: 'Core Healthcare Service Processing',
      granted: true,
      timestampLabel: 'Oct 01, 2026 · 09:15 AM',
      note: 'Accepted during Aarogya onboarding',
    ),
    const ConsentHistoryEntry(
      id: 'ch_2',
      consentTitle: 'Share Medical Records with Consulting Doctors',
      granted: true,
      timestampLabel: 'Oct 15, 2026 · 02:40 PM',
      note: 'Enabled before HAMS Hospital cardiology consultation',
    ),
  ];

  List<ConsentPreference> get preferences => List.unmodifiable(_preferences);
  List<ConsentHistoryEntry> get history => List.unmodifiable(_history);

  bool isConsentGranted(String key) {
    final match = _preferences.where((p) => p.key == key);
    return match.isNotEmpty && match.first.isGranted;
  }

  bool get doctorRecordSharingEnabled =>
      isConsentGranted('doctor_record_sharing');

  void updateConsent(String key, bool granted) {
    final idx = _preferences.indexWhere((p) => p.key == key);
    if (idx == -1) return;
    final pref = _preferences[idx];
    if (pref.isRequired && !granted) return;

    _preferences[idx] = pref.copyWith(isGranted: granted);
    _history.insert(
      0,
      ConsentHistoryEntry(
        id: 'ch_${DateTime.now().millisecondsSinceEpoch}',
        consentTitle: pref.title,
        granted: granted,
        timestampLabel: 'Just now',
        note: granted
            ? 'Consent granted from Privacy Settings'
            : 'Consent revoked from Privacy Settings',
      ),
    );
  }
}
