enum AppRole {
  patient,
  doctor;

  String get value => switch (this) {
        AppRole.patient => 'patient',
        AppRole.doctor => 'doctor',
      };

  String get displayName => switch (this) {
        AppRole.patient => 'Patient',
        AppRole.doctor => 'Doctor',
      };

  static AppRole fromString(String? raw) {
    final normalized = raw?.trim().toLowerCase();
    if (normalized == 'doctor') {
      return AppRole.doctor;
    }
    return AppRole.patient;
  }
}
