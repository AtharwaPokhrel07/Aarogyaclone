import 'package:flutter/material.dart';
import 'package:aarogya/model/app_role.dart';
import 'package:aarogya/model/healthcare_models.dart';

/// Frontend-only state management holding temporary mock data and active session.
/// Structured cleanly so Firebase Authentication and Cloud Firestore repositories
/// can replace these in-memory methods in a future backend phase without rebuilding UI.
class AppStateViewModel extends ChangeNotifier {
  AppStateViewModel() {
    _seedMockData();
  }

  AppAccount? _currentUser;
  final List<AppAccount> _accounts = [];
  final List<DoctorModel> _doctors = [];
  final List<HospitalModel> _hospitals = [];
  final List<AppointmentModel> _appointments = [];
  final List<PrescriptionModel> _prescriptions = [];
  final List<LabReportModel> _labReports = [];
  final List<MedicineInfoModel> _medicines = [];
  final List<AppNotificationModel> _notifications = [];

  bool _appointmentRemindersEnabled = true;
  bool _promotionalNotificationsEnabled = false;
  bool _biometricLockEnabled = false;

  AppAccount? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  AppRole? get currentRole => _currentUser?.role;

  List<DoctorModel> get doctors => List.unmodifiable(_doctors);
  List<HospitalModel> get hospitals => List.unmodifiable(_hospitals);
  List<AppointmentModel> get appointments => List.unmodifiable(_appointments);
  List<PrescriptionModel> get prescriptions => List.unmodifiable(_prescriptions);
  List<LabReportModel> get labReports => List.unmodifiable(_labReports);
  List<MedicineInfoModel> get medicines => List.unmodifiable(_medicines);

  bool get appointmentRemindersEnabled => _appointmentRemindersEnabled;
  bool get promotionalNotificationsEnabled => _promotionalNotificationsEnabled;
  bool get biometricLockEnabled => _biometricLockEnabled;

  void _seedMockData() {
    final now = DateUtils.dateOnly(DateTime.now());

    _accounts.addAll([
      const AppAccount(
        id: 'pat_1',
        firstName: 'Aarav',
        lastName: 'Adhikari',
        email: 'patient@aarogya.com',
        phone: '9841000001',
        password: 'Aarogya@123',
        role: AppRole.patient,
        gender: 'Male',
        dateOfBirth: '1997-04-14',
        bloodGroup: 'O+',
        address: 'Baneshwor, Kathmandu',
        emergencyContact: '9841000099',
        allergies: 'Penicillin',
      ),
      const AppAccount(
        id: 'usr_doc_1',
        firstName: 'Sandeep',
        lastName: 'Kunwar',
        email: 'doctor@aarogya.com',
        phone: '9851000002',
        password: 'Aarogya@123',
        role: AppRole.doctor,
        doctorId: 'doc_1',
        gender: 'Male',
        dateOfBirth: '1984-09-21',
        bloodGroup: 'B+',
        address: 'Dhumbarahi, Kathmandu',
        emergencyContact: '9851000088',
        allergies: 'None reported',
      ),
    ]);

    _doctors.addAll([
      const DoctorModel(
        id: 'doc_1',
        name: 'Dr. Sandeep Kunwar',
        specialty: 'Cardiologist',
        category: 'Cardiology',
        qualification: 'MBBS, MD (Cardiology)',
        experience: '12+ years experience',
        nmcNumber: 'NMC-14820',
        hospital: 'HAMS Hospital, Dhumbarahi',
        city: 'Kathmandu',
        rating: 4.9,
        reviews: 128,
        fee: 1200,
        bio:
            'Senior Interventional Cardiologist specializing in preventive heart care, hypertension, ECG/Echo evaluation, and coronary artery management.',
        availableWeekdays: {
          DateTime.monday,
          DateTime.tuesday,
          DateTime.wednesday,
          DateTime.thursday,
          DateTime.friday,
          DateTime.sunday,
        },
        morningSlots: [
          '10:00 AM',
          '10:20 AM',
          '10:40 AM',
          '11:00 AM',
          '11:20 AM',
          '11:40 AM',
        ],
        afternoonSlots: [
          '2:00 PM',
          '2:20 PM',
          '2:40 PM',
          '3:00 PM',
          '3:20 PM',
          '3:40 PM',
        ],
        unavailableSlots: {'11:40 AM', '3:20 PM'},
        availabilityLabel: 'Today · 10:30 AM',
      ),
      const DoctorModel(
        id: 'doc_2',
        name: 'Dr. Anisha Shrestha',
        specialty: 'Dermatologist',
        category: 'Dermatology',
        qualification: 'MBBS, MD (Dermatology)',
        experience: '8+ years experience',
        nmcNumber: 'NMC-19234',
        hospital: 'Norvic Hospital, Thapathali',
        city: 'Kathmandu',
        rating: 4.8,
        reviews: 96,
        fee: 1000,
        bio:
            'Board-certified dermatologist experienced in clinical dermatology, acne management, allergy care, and skin wellness treatments.',
        availableWeekdays: {
          DateTime.monday,
          DateTime.wednesday,
          DateTime.thursday,
          DateTime.friday,
          DateTime.sunday,
        },
        morningSlots: [
          '10:00 AM',
          '10:20 AM',
          '10:40 AM',
          '11:00 AM',
          '11:20 AM',
          '11:40 AM',
        ],
        afternoonSlots: [
          '2:00 PM',
          '2:20 PM',
          '2:40 PM',
          '3:00 PM',
          '3:20 PM',
          '3:40 PM',
        ],
        unavailableSlots: {'10:40 AM', '2:40 PM'},
        availabilityLabel: 'Today · 2:00 PM',
      ),
      const DoctorModel(
        id: 'doc_3',
        name: 'Dr. Prakash Sharma',
        specialty: 'General Physician',
        category: 'General',
        qualification: 'MBBS, MD (Internal Medicine)',
        experience: '15+ years experience',
        nmcNumber: 'NMC-11092',
        hospital: 'Grande Hospital, Dhapasi',
        city: 'Kathmandu',
        rating: 4.9,
        reviews: 154,
        fee: 800,
        bio:
            'Consultant Internal Medicine specialist focusing on diabetes, thyroid disorders, seasonal infections, and comprehensive preventive checkups.',
        availableWeekdays: {
          DateTime.monday,
          DateTime.tuesday,
          DateTime.wednesday,
          DateTime.friday,
          DateTime.saturday,
          DateTime.sunday,
        },
        morningSlots: [
          '9:00 AM',
          '9:30 AM',
          '10:00 AM',
          '10:30 AM',
          '11:00 AM',
          '11:30 AM',
        ],
        afternoonSlots: [
          '2:00 PM',
          '2:30 PM',
          '3:00 PM',
          '3:30 PM',
          '4:00 PM',
          '4:30 PM',
        ],
        unavailableSlots: {'11:30 AM'},
        availabilityLabel: 'Tomorrow · 9:00 AM',
      ),
      const DoctorModel(
        id: 'doc_4',
        name: 'Dr. Bikash Gurung',
        specialty: 'Neurologist',
        category: 'Neurology',
        qualification: 'MBBS, DM (Neurology)',
        experience: '10+ years experience',
        nmcNumber: 'NMC-16405',
        hospital: 'Nepal Mediciti Hospital, Bhaisepati',
        city: 'Lalitpur',
        rating: 4.8,
        reviews: 82,
        fee: 1500,
        bio:
            'Specialist in migraine management, epilepsy care, stroke rehabilitation, and peripheral nerve disorders.',
        availableWeekdays: {
          DateTime.monday,
          DateTime.tuesday,
          DateTime.thursday,
          DateTime.friday,
        },
        morningSlots: [
          '10:00 AM',
          '10:30 AM',
          '11:00 AM',
          '11:30 AM',
        ],
        afternoonSlots: [
          '2:00 PM',
          '2:30 PM',
          '3:00 PM',
          '3:30 PM',
        ],
        unavailableSlots: {'3:30 PM'},
        availabilityLabel: 'Thu · 10:30 AM',
      ),
      const DoctorModel(
        id: 'doc_5',
        name: 'Dr. Sunita Karki',
        specialty: 'Pediatrician',
        category: 'Pediatrics',
        qualification: 'MBBS, MD (Pediatrics)',
        experience: '9+ years experience',
        nmcNumber: 'NMC-17841',
        hospital: 'Patan Hospital, Lagankhel',
        city: 'Lalitpur',
        rating: 4.9,
        reviews: 112,
        fee: 900,
        bio:
            'Dedicated child health specialist offering newborn care, immunization guidance, nutrition counseling, and pediatric respiratory care.',
        availableWeekdays: {
          DateTime.monday,
          DateTime.wednesday,
          DateTime.friday,
          DateTime.sunday,
        },
        morningSlots: [
          '9:30 AM',
          '10:00 AM',
          '10:30 AM',
          '11:00 AM',
        ],
        afternoonSlots: [
          '1:30 PM',
          '2:00 PM',
          '2:30 PM',
          '3:00 PM',
        ],
        unavailableSlots: {'2:30 PM'},
        availabilityLabel: 'Today · 1:30 PM',
      ),
      const DoctorModel(
        id: 'doc_6',
        name: 'Dr. Roshan Thapa',
        specialty: 'Orthopedic Surgeon',
        category: 'Orthopedics',
        qualification: 'MBBS, MS (Orthopedics)',
        experience: '11+ years experience',
        nmcNumber: 'NMC-15318',
        hospital: 'B&B Hospital, Gwarko',
        city: 'Lalitpur',
        rating: 4.7,
        reviews: 79,
        fee: 1100,
        bio:
            'Orthopedic & sports injury specialist focusing on joint pain, fracture care, spine rehabilitation, and arthroscopy.',
        availableWeekdays: {
          DateTime.tuesday,
          DateTime.thursday,
          DateTime.friday,
          DateTime.sunday,
        },
        morningSlots: [
          '10:00 AM',
          '10:30 AM',
          '11:00 AM',
          '11:30 AM',
        ],
        afternoonSlots: [
          '2:00 PM',
          '2:30 PM',
          '3:00 PM',
          '3:30 PM',
        ],
        unavailableSlots: {'11:00 AM'},
        availabilityLabel: 'Tomorrow · 10:00 AM',
      ),
    ]);

    _hospitals.addAll([
      const HospitalModel(
        id: 'hosp_1',
        name: 'HAMS Hospital',
        city: 'Kathmandu',
        address: 'Dhumbarahi, Kathmandu',
        distanceKm: 2.4,
        phone: '+977 01-4377404',
        rating: 4.8,
        reviews: 412,
        departments: ['Cardiology', 'Emergency', 'Orthopedics', 'Internal Medicine'],
        isEmergency24x7: true,
        bedCount: 150,
        description:
            'Multi-specialty tertiary hospital with advanced cardiac care, 24/7 emergency trauma services, and modern diagnostic labs.',
      ),
      const HospitalModel(
        id: 'hosp_2',
        name: 'Norvic International Hospital',
        city: 'Kathmandu',
        address: 'Thapathali, Kathmandu',
        distanceKm: 3.1,
        phone: '+977 01-5970032',
        rating: 4.7,
        reviews: 520,
        departments: ['Cardiology', 'Dermatology', 'Neurology', 'General'],
        isEmergency24x7: true,
        bedCount: 200,
        description:
            'Premier healthcare facility offering specialized outpatient clinics, cardiac cath lab, and comprehensive health packages.',
      ),
      const HospitalModel(
        id: 'hosp_3',
        name: 'Grande International Hospital',
        city: 'Kathmandu',
        address: 'Dhapasi, Tokha, Kathmandu',
        distanceKm: 5.6,
        phone: '+977 01-5159266',
        rating: 4.8,
        reviews: 389,
        departments: ['General', 'Orthopedics', 'Neurology', 'Pediatrics'],
        isEmergency24x7: true,
        bedCount: 220,
        description:
            'Full-service international standard hospital known for multidisciplinary care, helipad evacuation, and critical care units.',
      ),
      const HospitalModel(
        id: 'hosp_4',
        name: 'Nepal Mediciti Hospital',
        city: 'Lalitpur',
        address: 'Sainbu, Bhaisepati, Lalitpur',
        distanceKm: 6.8,
        phone: '+977 01-4217766',
        rating: 4.9,
        reviews: 615,
        departments: ['Neurology', 'Cardiology', 'Pediatrics', 'Oncology'],
        isEmergency24x7: true,
        bedCount: 300,
        description:
            'Modern quaternary care hospital featuring specialized centers of excellence, robotic diagnostics, and 24/7 emergency care.',
      ),
      const HospitalModel(
        id: 'hosp_5',
        name: 'Patan Hospital',
        city: 'Lalitpur',
        address: 'Lagankhel, Lalitpur',
        distanceKm: 4.2,
        phone: '+977 01-5522295',
        rating: 4.6,
        reviews: 498,
        departments: ['Pediatrics', 'General', 'Maternity', 'Emergency'],
        isEmergency24x7: true,
        bedCount: 450,
        description:
            'Trusted teaching and community hospital providing accessible specialist clinics, pediatric care, and maternal health services.',
      ),
    ]);

    _appointments.addAll([
      AppointmentModel(
        id: 'apt_1',
        doctorId: 'doc_1',
        doctorName: 'Dr. Sandeep Kunwar',
        doctorSpecialty: 'Cardiologist',
        hospital: 'HAMS Hospital, Dhumbarahi',
        patientId: 'pat_1',
        patientName: 'Aarav Adhikari',
        patientPhone: '9841000001',
        patientAge: '29 yrs',
        patientBloodGroup: 'O+',
        reasonForVisit: 'Routine blood pressure & ECG follow-up',
        date: now.add(const Duration(days: 1)),
        timeSlot: '10:30 AM',
        fee: 1200,
        status: AppointmentStatus.confirmed,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      AppointmentModel(
        id: 'apt_2',
        doctorId: 'doc_1',
        doctorName: 'Dr. Sandeep Kunwar',
        doctorSpecialty: 'Cardiologist',
        hospital: 'HAMS Hospital, Dhumbarahi',
        patientId: 'pat_2',
        patientName: 'Sita Poudel',
        patientPhone: '9841223344',
        patientAge: '46 yrs',
        patientBloodGroup: 'A+',
        reasonForVisit: 'Mild chest tightness after brisk walking',
        date: now.add(const Duration(days: 1)),
        timeSlot: '11:00 AM',
        fee: 1200,
        status: AppointmentStatus.pending,
        createdAt: now,
      ),
      AppointmentModel(
        id: 'apt_3',
        doctorId: 'doc_1',
        doctorName: 'Dr. Sandeep Kunwar',
        doctorSpecialty: 'Cardiologist',
        hospital: 'HAMS Hospital, Dhumbarahi',
        patientId: 'pat_3',
        patientName: 'Bibek Maharjan',
        patientPhone: '9808112233',
        patientAge: '54 yrs',
        patientBloodGroup: 'B+',
        reasonForVisit: 'Cholesterol report review & medication check',
        date: now.add(const Duration(days: 2)),
        timeSlot: '2:00 PM',
        fee: 1200,
        status: AppointmentStatus.pending,
        createdAt: now,
      ),
      AppointmentModel(
        id: 'apt_4',
        doctorId: 'doc_2',
        doctorName: 'Dr. Anisha Shrestha',
        doctorSpecialty: 'Dermatologist',
        hospital: 'Norvic Hospital, Thapathali',
        patientId: 'pat_1',
        patientName: 'Aarav Adhikari',
        patientPhone: '9841000001',
        patientAge: '29 yrs',
        patientBloodGroup: 'O+',
        reasonForVisit: 'Seasonal skin rash consultation',
        doctorNotes: 'Prescribed soothing moisturizer and mild antihistamine.',
        date: now.subtract(const Duration(days: 8)),
        timeSlot: '2:20 PM',
        fee: 1000,
        status: AppointmentStatus.completed,
        createdAt: now.subtract(const Duration(days: 12)),
      ),
      AppointmentModel(
        id: 'apt_5',
        doctorId: 'doc_1',
        doctorName: 'Dr. Sandeep Kunwar',
        doctorSpecialty: 'Cardiologist',
        hospital: 'HAMS Hospital, Dhumbarahi',
        patientId: 'pat_4',
        patientName: 'Nabin Rai',
        patientPhone: '9849556677',
        patientAge: '38 yrs',
        patientBloodGroup: 'AB+',
        reasonForVisit: 'Annual cardiac wellness screening',
        doctorNotes: 'Normal sinus rhythm. Recommended 30 min daily walk.',
        date: now.subtract(const Duration(days: 3)),
        timeSlot: '10:00 AM',
        fee: 1200,
        status: AppointmentStatus.completed,
        createdAt: now.subtract(const Duration(days: 6)),
      ),
    ]);

    _prescriptions.addAll([
      const PrescriptionModel(
        id: 'rx_1',
        title: 'Cardiac Wellness & BP Care',
        doctorName: 'Dr. Sandeep Kunwar',
        hospital: 'HAMS Hospital, Dhumbarahi',
        dateLabel: 'Oct 18, 2026',
        diagnosis: 'Borderline Hypertension',
        medicines: [
          'Amlodipine 5 mg — 1 tablet once daily after breakfast',
          'Omega-3 Fish Oil 1000 mg — 1 capsule daily with dinner',
        ],
        notes: 'Monitor blood pressure twice a week and reduce sodium intake.',
      ),
      const PrescriptionModel(
        id: 'rx_2',
        title: 'Allergic Dermatitis Relief',
        doctorName: 'Dr. Anisha Shrestha',
        hospital: 'Norvic Hospital, Thapathali',
        dateLabel: 'Oct 02, 2026',
        diagnosis: 'Mild Contact Dermatitis',
        medicines: [
          'Cetirizine 10 mg — 1 tablet at bedtime for 5 days',
          'Calamine Soothing Lotion — Apply twice daily on affected area',
        ],
        notes: 'Avoid scented soaps for 2 weeks.',
      ),
    ]);

    _labReports.addAll([
      const LabReportModel(
        id: 'lab_1',
        title: 'Complete Blood Count (CBC)',
        labName: 'HAMS Diagnostics Lab',
        dateLabel: 'Oct 16, 2026',
        status: 'Normal',
        summary: 'All hematology parameters are within the healthy reference range.',
        keyMetrics: {
          'Hemoglobin': '14.6 g/dL',
          'WBC Count': '6,800 /µL',
          'Platelets': '245,000 /µL',
        },
      ),
      const LabReportModel(
        id: 'lab_2',
        title: 'Lipid Profile Panel',
        labName: 'Norvic Pathology Center',
        dateLabel: 'Sep 29, 2026',
        status: 'Review Advised',
        summary: 'LDL cholesterol is mildly elevated; follow-up with Cardiologist advised.',
        keyMetrics: {
          'Total Cholesterol': '208 mg/dL',
          'HDL': '48 mg/dL',
          'LDL': '134 mg/dL',
          'Triglycerides': '142 mg/dL',
        },
      ),
    ]);

    _medicines.addAll([
      const MedicineInfoModel(
        id: 'med_1',
        name: 'Paracetamol (Cetamol)',
        genericName: 'Acetaminophen',
        category: 'Pain & Fever',
        dosageForm: 'Tablet',
        strength: '500 mg',
        priceNpr: 25,
        uses: 'Relieves mild to moderate pain (headache, body ache) and reduces fever.',
        dosageGuidance: 'Adults: 1 tablet every 6–8 hours as needed. Do not exceed 4,000 mg in 24 hours.',
        sideEffects: 'Generally well tolerated; rare nausea or rash.',
        precautions: 'Avoid exceeding daily maximum dose; consult a doctor if you have liver disease.',
        requiresPrescription: false,
      ),
      const MedicineInfoModel(
        id: 'med_2',
        name: 'Cetirizine',
        genericName: 'Cetirizine Hydrochloride',
        category: 'Allergy',
        dosageForm: 'Tablet',
        strength: '10 mg',
        priceNpr: 60,
        uses: 'Treats seasonal allergies, sneezing, runny nose, watery eyes, and skin hives.',
        dosageGuidance: 'Adults: 10 mg once daily, preferably in the evening.',
        sideEffects: 'Mild drowsiness, dry mouth, or slight fatigue.',
        precautions: 'Use caution while driving until you know how it affects alertness.',
        requiresPrescription: false,
      ),
      const MedicineInfoModel(
        id: 'med_3',
        name: 'Amlodipine',
        genericName: 'Amlodipine Besylate',
        category: 'Heart & BP',
        dosageForm: 'Tablet',
        strength: '5 mg',
        priceNpr: 110,
        uses: 'Calcium channel blocker used to lower high blood pressure and manage angina.',
        dosageGuidance: 'Take once daily at the same time each day, strictly as prescribed by your physician.',
        sideEffects: 'Mild ankle swelling, flushing, dizziness, or fatigue.',
        precautions: 'Do not stop taking abruptly without consulting your cardiologist.',
        requiresPrescription: true,
      ),
      const MedicineInfoModel(
        id: 'med_4',
        name: 'Pantoprazole',
        genericName: 'Pantoprazole Sodium',
        category: 'Digestive Care',
        dosageForm: 'Enteric Tablet',
        strength: '40 mg',
        priceNpr: 140,
        uses: 'Reduces stomach acid to treat acid reflux (GERD), gastritis, and ulcers.',
        dosageGuidance: '1 tablet once daily 30 minutes before breakfast. Swallow whole.',
        sideEffects: 'Occasional headache, mild bloating, or diarrhea.',
        precautions: 'Long-term use should be monitored by a healthcare provider.',
        requiresPrescription: true,
      ),
      const MedicineInfoModel(
        id: 'med_5',
        name: 'Oral Rehydration Salts (Jeevan Jal)',
        genericName: 'Glucose + Sodium + Potassium Citrate',
        category: 'Hydration',
        dosageForm: 'Oral Powder Sachet',
        strength: '20.5 g',
        priceNpr: 15,
        uses: 'Prevents and treats dehydration caused by diarrhea, vomiting, or heat exhaustion.',
        dosageGuidance: 'Dissolve one full sachet in 1 liter of clean drinking water and sip frequently.',
        sideEffects: 'None when mixed properly.',
        precautions: 'Discard unused solution after 24 hours; seek medical care if symptoms persist.',
        requiresPrescription: false,
      ),
      const MedicineInfoModel(
        id: 'med_6',
        name: 'Vitamin D3 (Cholecalciferol)',
        genericName: 'Cholecalciferol',
        category: 'Vitamins',
        dosageForm: 'Softgel Capsule',
        strength: '60,000 IU',
        priceNpr: 180,
        uses: 'Supports bone strength, calcium absorption, and immune system health.',
        dosageGuidance: 'Typically 1 capsule once weekly with a main meal, or as directed by your doctor.',
        sideEffects: 'Rare when taken within recommended doses.',
        precautions: 'Avoid taking excessive doses without periodic blood Vitamin D checks.',
        requiresPrescription: false,
      ),
    ]);

    _notifications.addAll([
      const AppNotificationModel(
        id: 'notif_1',
        title: 'Appointment Reminder',
        message:
            'You have an upcoming appointment with Dr. Sandeep Kunwar tomorrow at 10:30 AM.',
        timeLabel: '2h ago',
        isRead: false,
        targetRole: AppRole.patient,
        relatedAppointmentId: 'apt_1',
      ),
      const AppNotificationModel(
        id: 'notif_2',
        title: 'Lab Report Ready',
        message: 'Your Complete Blood Count (CBC) report from HAMS Diagnostics is available.',
        timeLabel: 'Yesterday',
        isRead: true,
        targetRole: AppRole.patient,
      ),
      const AppNotificationModel(
        id: 'notif_3',
        title: 'New Appointment Request',
        message: 'Sita Poudel requested a cardiology slot for tomorrow at 11:00 AM.',
        timeLabel: '15m ago',
        isRead: false,
        targetRole: AppRole.doctor,
        relatedAppointmentId: 'apt_2',
      ),
      const AppNotificationModel(
        id: 'notif_4',
        title: 'New Appointment Request',
        message: 'Bibek Maharjan requested an appointment at 2:00 PM.',
        timeLabel: '1h ago',
        isRead: false,
        targetRole: AppRole.doctor,
        relatedAppointmentId: 'apt_3',
      ),
    ]);
  }

  // -------------------- AUTHENTICATION (MOCK FRONTEND) --------------------

  /// Validates credentials against stored mock accounts and sets currentUser.
  /// Returns null on success or a user-friendly error message on failure.
  String? login({
    required String identifier,
    required String password,
  }) {
    final normalized = identifier.trim().toLowerCase();
    for (final account in _accounts) {
      final matchesIdentifier = account.email.toLowerCase() == normalized ||
          account.phone.trim() == identifier.trim();
      if (matchesIdentifier) {
        if (account.password == password) {
          _currentUser = account;
          notifyListeners();
          return null;
        }
        return 'Incorrect password. Please try again.';
      }
    }
    return 'No account found for "$identifier". Try patient@aarogya.com or doctor@aarogya.com.';
  }

  bool emailOrPhoneExists(String email, String phone) {
    final cleanEmail = email.trim().toLowerCase();
    final cleanPhone = phone.trim();
    return _accounts.any(
      (a) =>
          a.email.toLowerCase() == cleanEmail ||
          (cleanPhone.isNotEmpty && a.phone.trim() == cleanPhone),
    );
  }

  AppAccount registerAndSignIn(RegistrationDraft draft) {
    final newId = 'usr_${DateTime.now().millisecondsSinceEpoch}';
    String? linkedDoctorId;

    if (draft.role == AppRole.doctor) {
      linkedDoctorId = 'doc_${DateTime.now().millisecondsSinceEpoch}';
      final fullName = '${draft.firstName.trim()} ${draft.lastName.trim()}'.trim();
      final doctorTitle = fullName.startsWith('Dr.') ? fullName : 'Dr. $fullName';

      _doctors.insert(
        0,
        DoctorModel(
          id: linkedDoctorId,
          name: doctorTitle,
          specialty: 'General Physician',
          category: 'General',
          qualification: 'MBBS, MD',
          experience: '5+ years experience',
          nmcNumber: 'NMC-20410',
          hospital: 'HAMS Hospital, Dhumbarahi',
          city: 'Kathmandu',
          rating: 5.0,
          reviews: 1,
          fee: 1000,
          bio:
              'Dedicated healthcare professional registered on Aarogya. Update your professional profile in the Profile tab.',
          availableWeekdays: const {
            DateTime.monday,
            DateTime.wednesday,
            DateTime.friday,
            DateTime.sunday,
          },
          morningSlots: const [
            '10:00 AM',
            '10:20 AM',
            '10:40 AM',
            '11:00 AM',
            '11:20 AM',
            '11:40 AM',
          ],
          afternoonSlots: const [
            '2:00 PM',
            '2:20 PM',
            '2:40 PM',
            '3:00 PM',
            '3:20 PM',
            '3:40 PM',
          ],
          unavailableSlots: const {},
          availabilityLabel: 'Available · 10:00 AM',
        ),
      );
    }

    final account = AppAccount(
      id: newId,
      firstName: draft.firstName.trim(),
      lastName: draft.lastName.trim(),
      email: draft.email.trim(),
      phone: draft.phone.trim(),
      password: draft.password,
      role: draft.role,
      doctorId: linkedDoctorId,
    );

    _accounts.add(account);
    _currentUser = account;
    notifyListeners();
    return account;
  }

  bool resetPasswordForIdentifier(String identifier, String newPassword) {
    final normalized = identifier.trim().toLowerCase();
    final idx = _accounts.indexWhere(
      (a) =>
          a.email.toLowerCase() == normalized ||
          a.phone.trim() == identifier.trim(),
    );
    if (idx == -1) return false;
    _accounts[idx] = _accounts[idx].copyWith(password: newPassword);
    if (_currentUser?.id == _accounts[idx].id) {
      _currentUser = _accounts[idx];
    }
    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  // -------------------- PROFILE HELPERS --------------------

  DoctorModel? get currentDoctorProfile {
    final user = _currentUser;
    if (user == null || user.role != AppRole.doctor) return null;
    final targetId = user.doctorId ?? 'doc_1';
    try {
      return _doctors.firstWhere((d) => d.id == targetId);
    } catch (_) {
      return _doctors.isNotEmpty ? _doctors.first : null;
    }
  }

  DoctorModel? getDoctorById(String id) {
    try {
      return _doctors.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }

  DoctorModel? getDoctorByName(String name) {
    try {
      return _doctors.firstWhere(
        (d) => d.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  void updateCurrentAccountProfile({
    required String firstName,
    required String lastName,
    required String phone,
    required String gender,
    required String dateOfBirth,
    required String bloodGroup,
    required String address,
    required String emergencyContact,
    required String allergies,
  }) {
    final user = _currentUser;
    if (user == null) return;
    final updated = user.copyWith(
      firstName: firstName.trim(),
      lastName: lastName.trim(),
      phone: phone.trim(),
      gender: gender.trim(),
      dateOfBirth: dateOfBirth.trim(),
      bloodGroup: bloodGroup.trim(),
      address: address.trim(),
      emergencyContact: emergencyContact.trim(),
      allergies: allergies.trim(),
    );
    _currentUser = updated;
    final idx = _accounts.indexWhere((a) => a.id == user.id);
    if (idx != -1) {
      _accounts[idx] = updated;
    }
    notifyListeners();
  }

  void updateDoctorProfile({
    required String doctorId,
    required String name,
    required String specialty,
    required String category,
    required String qualification,
    required String experience,
    required String nmcNumber,
    required String hospital,
    required String city,
    required int fee,
    required String bio,
  }) {
    final idx = _doctors.indexWhere((d) => d.id == doctorId);
    if (idx == -1) return;
    _doctors[idx] = _doctors[idx].copyWith(
      name: name.trim(),
      specialty: specialty.trim(),
      category: category.trim(),
      qualification: qualification.trim(),
      experience: experience.trim(),
      nmcNumber: nmcNumber.trim(),
      hospital: hospital.trim(),
      city: city.trim(),
      fee: fee,
      bio: bio.trim(),
    );
    notifyListeners();
  }

  void updateDoctorAvailability({
    required String doctorId,
    required Set<int> availableWeekdays,
    required Set<String> unavailableSlots,
    int? fee,
  }) {
    final idx = _doctors.indexWhere((d) => d.id == doctorId);
    if (idx == -1) return;
    final doc = _doctors[idx];
    final openSlots = [
      ...doc.morningSlots,
      ...doc.afternoonSlots,
    ].where((s) => !unavailableSlots.contains(s)).toList();
    final label = openSlots.isEmpty
        ? 'No open slots'
        : 'Next slot · ${openSlots.first}';

    _doctors[idx] = doc.copyWith(
      availableWeekdays: Set<int>.from(availableWeekdays),
      unavailableSlots: Set<String>.from(unavailableSlots),
      fee: fee ?? doc.fee,
      availabilityLabel: label,
    );
    notifyListeners();
  }

  // -------------------- APPOINTMENTS --------------------

  List<AppointmentModel> get currentPatientAppointments {
    final userId = _currentUser?.id ?? 'pat_1';
    final list = _appointments.where((a) => a.patientId == userId).toList();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  AppointmentModel? get nextPatientUpcomingAppointment {
    final today = DateUtils.dateOnly(DateTime.now());
    final upcoming = currentPatientAppointments
        .where(
          (a) =>
              (a.status == AppointmentStatus.confirmed ||
                  a.status == AppointmentStatus.pending) &&
              !DateUtils.dateOnly(a.date).isBefore(today),
        )
        .toList();
    if (upcoming.isEmpty) return null;
    upcoming.sort((a, b) => a.date.compareTo(b.date));
    return upcoming.first;
  }

  List<AppointmentModel> get currentDoctorAppointments {
    final docId = currentDoctorProfile?.id ?? 'doc_1';
    final list = _appointments.where((a) => a.doctorId == docId).toList();
    list.sort((a, b) => a.date.compareTo(b.date));
    return list;
  }

  AppointmentModel bookAppointment({
    required DoctorModel doctor,
    required DateTime date,
    required String timeSlot,
    String reasonForVisit = 'General Consultation',
  }) {
    final user = _currentUser;
    final appointment = AppointmentModel(
      id: 'apt_${DateTime.now().millisecondsSinceEpoch}',
      doctorId: doctor.id,
      doctorName: doctor.name,
      doctorSpecialty: doctor.specialty,
      hospital: doctor.hospital,
      patientId: user?.id ?? 'pat_1',
      patientName: user?.fullName ?? 'Aarav Adhikari',
      patientPhone: user?.phone ?? '9841000001',
      patientBloodGroup: user?.bloodGroup ?? 'O+',
      reasonForVisit: reasonForVisit.trim().isEmpty
          ? 'General Consultation'
          : reasonForVisit.trim(),
      date: DateUtils.dateOnly(date),
      timeSlot: timeSlot,
      fee: doctor.fee,
      status: AppointmentStatus.pending,
      createdAt: DateTime.now(),
    );
    _appointments.insert(0, appointment);

    _notifications.insert(
      0,
      AppNotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}_p',
        title: 'Appointment Requested',
        message:
            'Your booking with ${doctor.name} at $timeSlot has been submitted.',
        timeLabel: 'Just now',
        isRead: false,
        targetRole: AppRole.patient,
        relatedAppointmentId: appointment.id,
      ),
    );
    _notifications.insert(
      0,
      AppNotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}_d',
        title: 'New Appointment Request',
        message:
            '${appointment.patientName} requested an appointment at $timeSlot.',
        timeLabel: 'Just now',
        isRead: false,
        targetRole: AppRole.doctor,
        relatedAppointmentId: appointment.id,
      ),
    );
    notifyListeners();
    return appointment;
  }

  void cancelAppointment(String appointmentId) {
    final idx = _appointments.indexWhere((a) => a.id == appointmentId);
    if (idx == -1) return;
    _appointments[idx] = _appointments[idx].copyWith(
      status: AppointmentStatus.cancelled,
    );
    notifyListeners();
  }

  void acceptAppointment(String appointmentId) {
    final idx = _appointments.indexWhere((a) => a.id == appointmentId);
    if (idx == -1) return;
    final apt = _appointments[idx];
    _appointments[idx] = apt.copyWith(status: AppointmentStatus.confirmed);
    _notifications.insert(
      0,
      AppNotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Appointment Confirmed',
        message:
            '${apt.doctorName} confirmed your appointment at ${apt.timeSlot}.',
        timeLabel: 'Just now',
        isRead: false,
        targetRole: AppRole.patient,
        relatedAppointmentId: apt.id,
      ),
    );
    notifyListeners();
  }

  void declineAppointment(String appointmentId, {String? reason}) {
    final idx = _appointments.indexWhere((a) => a.id == appointmentId);
    if (idx == -1) return;
    final apt = _appointments[idx];
    _appointments[idx] = apt.copyWith(
      status: AppointmentStatus.declined,
      doctorNotes: reason ?? 'Declined due to schedule conflict.',
    );
    _notifications.insert(
      0,
      AppNotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Appointment Declined',
        message:
            '${apt.doctorName} could not accept the ${apt.timeSlot} request.',
        timeLabel: 'Just now',
        isRead: false,
        targetRole: AppRole.patient,
        relatedAppointmentId: apt.id,
      ),
    );
    notifyListeners();
  }

  void completeAppointment(String appointmentId, {String? notes}) {
    final idx = _appointments.indexWhere((a) => a.id == appointmentId);
    if (idx == -1) return;
    _appointments[idx] = _appointments[idx].copyWith(
      status: AppointmentStatus.completed,
      doctorNotes: (notes != null && notes.trim().isNotEmpty)
          ? notes.trim()
          : _appointments[idx].doctorNotes,
    );
    notifyListeners();
  }

  // -------------------- NOTIFICATIONS & SETTINGS --------------------

  List<AppNotificationModel> notificationsFor(AppRole role) {
    return _notifications.where((n) => n.targetRole == role).toList();
  }

  int unreadCountFor(AppRole role) {
    return _notifications
        .where((n) => n.targetRole == role && !n.isRead)
        .length;
  }

  void markAllNotificationsRead(AppRole role) {
    for (int i = 0; i < _notifications.length; i++) {
      if (_notifications[i].targetRole == role && !_notifications[i].isRead) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
      }
    }
    notifyListeners();
  }

  void setAppointmentReminders(bool value) {
    _appointmentRemindersEnabled = value;
    notifyListeners();
  }

  void setPromotionalNotifications(bool value) {
    _promotionalNotificationsEnabled = value;
    notifyListeners();
  }

  void setBiometricLock(bool value) {
    _biometricLockEnabled = value;
    notifyListeners();
  }
}
