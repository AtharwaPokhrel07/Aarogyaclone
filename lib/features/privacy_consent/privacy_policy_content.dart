class PrivacyPolicySection {
  final String title;
  final String summary;
  final List<String> points;

  const PrivacyPolicySection({
    required this.title,
    required this.summary,
    required this.points,
  });
}

class PrivacyPolicyContent {
  const PrivacyPolicyContent._();

  static const String effectiveDate = 'October 2026';
  static const String version = 'Policy v1.2';

  static const List<PrivacyPolicySection> sections = [
    PrivacyPolicySection(
      title: '1. Healthcare Data We Collect',
      summary:
          'Aarogya collects only the information necessary to coordinate appointments, medical records, and clinical communication.',
      points: [
        'Account identity details: full name, email address, phone number, and chosen role (Patient or Doctor).',
        'Health profile information: blood group, known allergies, emergency contacts, and family member profiles you choose to add.',
        'Clinical documents: digital prescriptions, laboratory reports, and uploaded medical files.',
      ],
    ),
    PrivacyPolicySection(
      title: '2. Role-Based Access & Protection',
      summary:
          'Strict separation between patient and doctor portals ensures only authorized individuals can view medical information.',
      points: [
        'Patients retain direct control over their own and linked family medical records.',
        'Doctors only view clinical details for patients who have booked an active consultation and granted record-sharing consent.',
        'Sensitive health records are stored in protected record containers with access audit trails.',
      ],
    ),
    PrivacyPolicySection(
      title: '3. Consent & Data Sharing Choices',
      summary:
          'You decide how your health data is shared across care providers, reminders, and emergency workflows.',
      points: [
        'You may enable or revoke doctor record-sharing consent at any time in Consent Management.',
        'Appointment reminders, queue updates, and medication alerts can be customized individually.',
        'Aarogya does not sell personal health data to third-party advertisers.',
      ],
    ),
    PrivacyPolicySection(
      title: '4. Your Privacy Rights',
      summary:
          'You remain the owner of your personal healthcare records on Aarogya.',
      points: [
        'Right to view, update, and export your personal health profile and clinical records.',
        'Right to review access logs and revoke permissions previously granted.',
        'Right to contact Aarogya Privacy Support at privacy@aarogya.com.np for data inquiries.',
      ],
    ),
  ];
}
