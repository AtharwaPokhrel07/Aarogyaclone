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
  final List<PaymentTransactionModel> _transactions = [];
  final List<FamilyMemberModel> _familyMembers = [];
  final List<QueueStatusModel> _queues = [];
  final List<DoctorReviewModel> _doctorReviews = [];
  final List<ChatMessageModel> _chatMessages = [];
  final List<UploadedReportModel> _uploadedReports = [];
  final List<MedicationReminderModel> _medicationReminders = [];
  final List<HealthMeasurementModel> _healthMeasurements = [];
  final List<HealthArticleModel> _healthArticles = [];
  final List<VaccinationReminderModel> _vaccinations = [];
  final List<EmergencyContactModel> _emergencyContacts = [];
  final List<SymptomGuidanceModel> _symptomGuidanceList = [];

  late LifestyleLogModel _todayLifestyle;
  late HealthInsuranceModel _healthInsurance;

  bool _appointmentRemindersEnabled = true;
  bool _promotionalNotificationsEnabled = false;
  bool _biometricLockEnabled = false;
  bool _medicationRemindersEnabled = true;
  bool _queueAlertsEnabled = true;
  bool _paymentAlertsEnabled = true;
  String _selectedLanguage = 'English';
  String _appearanceDensity = 'Standard';
  bool _largeTextEnabled = false;
  bool _highContrastBordersEnabled = false;
  bool _reducedMotionEnabled = false;

  AppAccount? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  AppRole? get currentRole => _currentUser?.role;

  List<DoctorModel> get doctors => List.unmodifiable(_doctors);
  List<HospitalModel> get hospitals => List.unmodifiable(_hospitals);
  List<AppointmentModel> get appointments => List.unmodifiable(_appointments);
  List<PrescriptionModel> get prescriptions => List.unmodifiable(_prescriptions);
  List<LabReportModel> get labReports => List.unmodifiable(_labReports);
  List<MedicineInfoModel> get medicines => List.unmodifiable(_medicines);
  List<PaymentTransactionModel> get transactions => List.unmodifiable(_transactions);
  List<FamilyMemberModel> get familyMembers => List.unmodifiable(_familyMembers);
  List<QueueStatusModel> get queues => List.unmodifiable(_queues);
  List<DoctorReviewModel> get doctorReviews => List.unmodifiable(_doctorReviews);
  List<UploadedReportModel> get uploadedReports =>
      List.unmodifiable(_uploadedReports);
  List<MedicationReminderModel> get medicationReminders =>
      List.unmodifiable(_medicationReminders);
  List<HealthMeasurementModel> get healthMeasurements =>
      List.unmodifiable(_healthMeasurements);
  LifestyleLogModel get todayLifestyle => _todayLifestyle;
  List<HealthArticleModel> get healthArticles =>
      List.unmodifiable(_healthArticles);
  List<VaccinationReminderModel> get vaccinations =>
      List.unmodifiable(_vaccinations);
  HealthInsuranceModel get healthInsurance => _healthInsurance;
  List<EmergencyContactModel> get emergencyContacts =>
      List.unmodifiable(_emergencyContacts);
  List<SymptomGuidanceModel> get symptomGuidanceList =>
      List.unmodifiable(_symptomGuidanceList);

  bool get appointmentRemindersEnabled => _appointmentRemindersEnabled;
  bool get promotionalNotificationsEnabled => _promotionalNotificationsEnabled;
  bool get biometricLockEnabled => _biometricLockEnabled;
  bool get medicationRemindersEnabled => _medicationRemindersEnabled;
  bool get queueAlertsEnabled => _queueAlertsEnabled;
  bool get paymentAlertsEnabled => _paymentAlertsEnabled;
  String get selectedLanguage => _selectedLanguage;
  String get appearanceDensity => _appearanceDensity;
  bool get largeTextEnabled => _largeTextEnabled;
  bool get highContrastBordersEnabled => _highContrastBordersEnabled;
  bool get reducedMotionEnabled => _reducedMotionEnabled;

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
      const DoctorModel(
        id: 'doc_7',
        name: 'Dr. Meera Basnet',
        specialty: 'Gynecologist & Obstetrician',
        category: 'Gynecology',
        qualification: 'MBBS, MS (OB/GYN)',
        experience: '13+ years experience',
        nmcNumber: 'NMC-14102',
        hospital: 'Norvic International Hospital, Thapathali',
        city: 'Kathmandu',
        rating: 4.9,
        reviews: 141,
        fee: 1100,
        bio:
            'Consultant Obstetrician and Gynecologist specializing in prenatal care, women’s preventive screenings, and reproductive wellness.',
        availableWeekdays: {
          DateTime.monday,
          DateTime.tuesday,
          DateTime.wednesday,
          DateTime.friday,
          DateTime.sunday,
        },
        morningSlots: ['9:30 AM', '10:00 AM', '10:30 AM', '11:00 AM'],
        afternoonSlots: ['2:00 PM', '2:30 PM', '3:00 PM', '3:30 PM'],
        unavailableSlots: {'10:30 AM'},
        availabilityLabel: 'Today · 2:00 PM',
      ),
      const DoctorModel(
        id: 'doc_8',
        name: 'Dr. Dipendra Regmi',
        specialty: 'ENT Specialist',
        category: 'ENT',
        qualification: 'MBBS, MS (Otolaryngology)',
        experience: '9+ years experience',
        nmcNumber: 'NMC-17118',
        hospital: 'HAMS Hospital, Dhumbarahi',
        city: 'Kathmandu',
        rating: 4.7,
        reviews: 68,
        fee: 950,
        bio:
            'Experienced Ear, Nose, and Throat surgeon managing sinusitis, hearing loss, allergy-related rhinitis, and voice disorders.',
        availableWeekdays: {
          DateTime.monday,
          DateTime.wednesday,
          DateTime.thursday,
          DateTime.saturday,
        },
        morningSlots: ['10:00 AM', '10:30 AM', '11:00 AM', '11:30 AM'],
        afternoonSlots: ['2:00 PM', '2:30 PM', '3:00 PM'],
        unavailableSlots: {'2:30 PM'},
        availabilityLabel: 'Today · 10:00 AM',
      ),
      const DoctorModel(
        id: 'doc_9',
        name: 'Dr. Kabita Joshi',
        specialty: 'Ophthalmologist',
        category: 'Ophthalmology',
        qualification: 'MBBS, MD (Ophthalmology)',
        experience: '10+ years experience',
        nmcNumber: 'NMC-16090',
        hospital: 'Grande International Hospital, Dhapasi',
        city: 'Kathmandu',
        rating: 4.8,
        reviews: 94,
        fee: 900,
        bio:
            'Eye care specialist offering comprehensive vision exams, cataract evaluation, dry eye management, and diabetic retinopathy screening.',
        availableWeekdays: {
          DateTime.tuesday,
          DateTime.wednesday,
          DateTime.thursday,
          DateTime.sunday,
        },
        morningSlots: ['9:00 AM', '9:30 AM', '10:00 AM', '10:30 AM'],
        afternoonSlots: ['1:30 PM', '2:00 PM', '2:30 PM'],
        unavailableSlots: {'9:30 AM'},
        availabilityLabel: 'Tomorrow · 9:00 AM',
      ),
      const DoctorModel(
        id: 'doc_10',
        name: 'Dr. Pramod Acharya',
        specialty: 'Psychiatrist',
        category: 'Psychiatry',
        qualification: 'MBBS, MD (Psychiatry)',
        experience: '11+ years experience',
        nmcNumber: 'NMC-15904',
        hospital: 'Patan Hospital, Lagankhel',
        city: 'Lalitpur',
        rating: 4.9,
        reviews: 87,
        fee: 1300,
        bio:
            'Compassionate mental health specialist helping adults and adolescents with anxiety, sleep disorders, stress management, and mood care.',
        availableWeekdays: {
          DateTime.monday,
          DateTime.tuesday,
          DateTime.thursday,
          DateTime.friday,
        },
        morningSlots: ['10:00 AM', '10:40 AM', '11:20 AM'],
        afternoonSlots: ['2:00 PM', '2:40 PM', '3:20 PM'],
        unavailableSlots: {'2:40 PM'},
        availabilityLabel: 'Today · 2:00 PM',
      ),
      const DoctorModel(
        id: 'doc_11',
        name: 'Dr. Srijana Lama',
        specialty: 'Dental Surgeon',
        category: 'Dentistry',
        qualification: 'BDS, MDS (Prosthodontics)',
        experience: '7+ years experience',
        nmcNumber: 'NMC-20144',
        hospital: 'Nepal Mediciti Hospital, Bhaisepati',
        city: 'Lalitpur',
        rating: 4.8,
        reviews: 73,
        fee: 700,
        bio:
            'Dental and oral health clinician focused on painless restorative care, preventive scaling, root canal therapy, and smile rehabilitation.',
        availableWeekdays: {
          DateTime.monday,
          DateTime.wednesday,
          DateTime.friday,
          DateTime.saturday,
          DateTime.sunday,
        },
        morningSlots: ['10:00 AM', '10:30 AM', '11:00 AM', '11:30 AM'],
        afternoonSlots: ['2:00 PM', '2:30 PM', '3:00 PM', '3:30 PM'],
        unavailableSlots: {'11:30 AM'},
        availabilityLabel: 'Today · 10:30 AM',
      ),
      const DoctorModel(
        id: 'doc_12',
        name: 'Dr. Subash Bhattarai',
        specialty: 'Gastroenterologist',
        category: 'Gastroenterology',
        qualification: 'MBBS, DM (Gastroenterology)',
        experience: '14+ years experience',
        nmcNumber: 'NMC-13211',
        hospital: 'Grande International Hospital, Dhapasi',
        city: 'Kathmandu',
        rating: 4.9,
        reviews: 109,
        fee: 1400,
        bio:
            'Digestive health and hepatology specialist treating acid reflux, liver disorders, IBS, and therapeutic endoscopy evaluations.',
        availableWeekdays: {
          DateTime.monday,
          DateTime.tuesday,
          DateTime.thursday,
          DateTime.sunday,
        },
        morningSlots: ['9:30 AM', '10:00 AM', '10:30 AM', '11:00 AM'],
        afternoonSlots: ['2:00 PM', '2:30 PM', '3:00 PM'],
        unavailableSlots: {'10:00 AM'},
        availabilityLabel: 'Tomorrow · 9:30 AM',
      ),
      const DoctorModel(
        id: 'doc_13',
        name: 'Dr. Nirmala Khadka',
        specialty: 'Pulmonologist',
        category: 'Pulmonology',
        qualification: 'MBBS, MD (Pulmonary Medicine)',
        experience: '10+ years experience',
        nmcNumber: 'NMC-16882',
        hospital: 'HAMS Hospital, Dhumbarahi',
        city: 'Kathmandu',
        rating: 4.8,
        reviews: 64,
        fee: 1150,
        bio:
            'Respiratory medicine specialist managing asthma, chronic cough, allergies, COPD, and post-infection pulmonary recovery.',
        availableWeekdays: {
          DateTime.monday,
          DateTime.wednesday,
          DateTime.friday,
          DateTime.sunday,
        },
        morningSlots: ['10:00 AM', '10:30 AM', '11:00 AM'],
        afternoonSlots: ['2:00 PM', '2:30 PM', '3:00 PM'],
        unavailableSlots: {'3:00 PM'},
        availabilityLabel: 'Today · 11:00 AM',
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
        category: NotificationCategory.appointment,
      ),
      const AppNotificationModel(
        id: 'notif_2',
        title: 'Lab Report Ready',
        message:
            'Your Complete Blood Count (CBC) report from HAMS Diagnostics is available.',
        timeLabel: 'Yesterday',
        isRead: true,
        targetRole: AppRole.patient,
        category: NotificationCategory.general,
      ),
      const AppNotificationModel(
        id: 'notif_5',
        title: 'Queue Token Active (A-14)',
        message:
            'Currently serving A-11 at HAMS Hospital Cardiology OPD. Estimated wait: 18 mins.',
        timeLabel: '30m ago',
        isRead: false,
        targetRole: AppRole.patient,
        relatedAppointmentId: 'apt_1',
        category: NotificationCategory.queue,
      ),
      const AppNotificationModel(
        id: 'notif_6',
        title: 'Medication Reminder',
        message: 'Time to take Amlodipine 5 mg after breakfast.',
        timeLabel: '3h ago',
        isRead: false,
        targetRole: AppRole.patient,
        category: NotificationCategory.medication,
      ),
      const AppNotificationModel(
        id: 'notif_7',
        title: 'Payment Receipt Issued',
        message:
            'Payment of NPR 1,000 for Dr. Anisha Shrestha (eSewa) was confirmed.',
        timeLabel: '8 days ago',
        isRead: true,
        targetRole: AppRole.patient,
        relatedAppointmentId: 'apt_4',
        category: NotificationCategory.payment,
      ),
      const AppNotificationModel(
        id: 'notif_3',
        title: 'New Appointment Request',
        message:
            'Sita Poudel requested a cardiology slot for tomorrow at 11:00 AM.',
        timeLabel: '15m ago',
        isRead: false,
        targetRole: AppRole.doctor,
        relatedAppointmentId: 'apt_2',
        category: NotificationCategory.appointment,
      ),
      const AppNotificationModel(
        id: 'notif_4',
        title: 'New Appointment Request',
        message: 'Bibek Maharjan requested an appointment at 2:00 PM.',
        timeLabel: '1h ago',
        isRead: false,
        targetRole: AppRole.doctor,
        relatedAppointmentId: 'apt_3',
        category: NotificationCategory.appointment,
      ),
    ]);

    _transactions.addAll([
      PaymentTransactionModel(
        id: 'txn_1001',
        appointmentId: 'apt_1',
        doctorName: 'Dr. Sandeep Kunwar',
        hospital: 'HAMS Hospital, Dhumbarahi',
        patientName: 'Aarav Adhikari',
        consultationFee: 1200,
        bookingFee: 0,
        discount: 0,
        method: PaymentMethod.cash,
        status: PaymentStatus.payAtClinic,
        date: now.subtract(const Duration(days: 2)),
        referenceCode: 'ARG-CASH-2026101',
      ),
      PaymentTransactionModel(
        id: 'txn_1002',
        appointmentId: 'apt_4',
        doctorName: 'Dr. Anisha Shrestha',
        hospital: 'Norvic Hospital, Thapathali',
        patientName: 'Aarav Adhikari',
        consultationFee: 1000,
        bookingFee: 0,
        discount: 0,
        method: PaymentMethod.esewa,
        status: PaymentStatus.paid,
        date: now.subtract(const Duration(days: 8)),
        referenceCode: 'ARG-ESW-994218',
      ),
    ]);

    _familyMembers.addAll([
      const FamilyMemberModel(
        id: 'fam_1',
        fullName: 'Sarita Adhikari',
        relation: 'Mother',
        age: 56,
        gender: 'Female',
        bloodGroup: 'A+',
        phone: '9841000081',
        allergies: 'Sulfa drugs',
        chronicConditions: 'Mild Hypertension',
        emergencyNotes: 'Takes morning BP medication regularly.',
      ),
      const FamilyMemberModel(
        id: 'fam_2',
        fullName: 'Ramesh Adhikari',
        relation: 'Father',
        age: 61,
        gender: 'Male',
        bloodGroup: 'O+',
        phone: '9841000082',
        allergies: 'None reported',
        chronicConditions: 'Type 2 Diabetes (diet controlled)',
        emergencyNotes: 'Quarterly HbA1c checkup at Grande Hospital.',
      ),
      const FamilyMemberModel(
        id: 'fam_3',
        fullName: 'Aarohi Adhikari',
        relation: 'Sister',
        age: 22,
        gender: 'Female',
        bloodGroup: 'O+',
        phone: '9841000083',
        allergies: 'Dust pollen',
        chronicConditions: 'None',
      ),
    ]);

    _queues.addAll([
      const QueueStatusModel(
        appointmentId: 'apt_1',
        doctorName: 'Dr. Sandeep Kunwar',
        hospital: 'HAMS Hospital, Dhumbarahi',
        department: 'Cardiology OPD',
        roomNumber: 'Room 204, 2nd Floor',
        yourNumber: 14,
        currentServingNumber: 11,
        estimatedMinutesPerPatient: 6,
        checkInTimeLabel: '10:05 AM',
        notifyWhenNear: true,
      ),
    ]);

    _doctorReviews.addAll([
      const DoctorReviewModel(
        id: 'rev_1',
        doctorId: 'doc_1',
        doctorName: 'Dr. Sandeep Kunwar',
        patientName: 'Suman Shrestha',
        rating: 5,
        comment:
            'Very thorough and calm. Explained my ECG results clearly and gave practical lifestyle guidance.',
        dateLabel: 'Oct 12, 2026',
      ),
      const DoctorReviewModel(
        id: 'rev_2',
        doctorId: 'doc_1',
        doctorName: 'Dr. Sandeep Kunwar',
        patientName: 'Rita Pokhrel',
        rating: 5,
        comment:
            'Punctual OPD consultations and empathetic follow-up care.',
        dateLabel: 'Sep 28, 2026',
      ),
      const DoctorReviewModel(
        id: 'rev_3',
        doctorId: 'doc_2',
        doctorName: 'Dr. Anisha Shrestha',
        patientName: 'Aarav Adhikari',
        rating: 5,
        comment:
            'My seasonal rash cleared up within days. Very friendly and detailed advice.',
        dateLabel: 'Oct 05, 2026',
        isCurrentUser: true,
      ),
      const DoctorReviewModel(
        id: 'rev_4',
        doctorId: 'doc_3',
        doctorName: 'Dr. Prakash Sharma',
        patientName: 'Bishnu K.C.',
        rating: 5,
        comment:
            'Great internal medicine specialist. Always listens patiently before prescribing.',
        dateLabel: 'Oct 01, 2026',
      ),
    ]);

    _chatMessages.addAll([
      const ChatMessageModel(
        id: 'msg_1',
        doctorId: 'doc_1',
        senderName: 'Dr. Sandeep Kunwar',
        isFromPatient: false,
        text:
            'Hello Aarav, please bring your latest blood pressure log to tomorrow’s visit.',
        timestampLabel: 'Yesterday · 4:15 PM',
      ),
      const ChatMessageModel(
        id: 'msg_2',
        doctorId: 'doc_1',
        senderName: 'Aarav Adhikari',
        isFromPatient: true,
        text:
            'Thank you Doctor! I have logged my morning readings in Aarogya and will bring the lipid report too.',
        timestampLabel: 'Yesterday · 4:28 PM',
      ),
      const ChatMessageModel(
        id: 'msg_3',
        doctorId: 'doc_2',
        senderName: 'Dr. Anisha Shrestha',
        isFromPatient: false,
        text:
            'Hope your skin irritation has settled. Continue the soothing lotion for 3 more days.',
        timestampLabel: 'Oct 06 · 11:10 AM',
      ),
    ]);

    _uploadedReports.addAll([
      const UploadedReportModel(
        id: 'upl_1',
        title: '12-Lead Resting ECG Scan',
        category: 'Cardiology',
        facilityName: 'HAMS Hospital Diagnostics',
        dateLabel: 'Oct 14, 2026',
        fileFormat: 'PDF',
        fileSizeLabel: '1.8 MB',
        notes: 'Normal sinus rhythm, heart rate 72 bpm.',
      ),
      const UploadedReportModel(
        id: 'upl_2',
        title: 'Thyroid Function Panel (TSH/T3/T4)',
        category: 'Pathology',
        facilityName: 'Norvic Diagnostics Lab',
        dateLabel: 'Aug 21, 2026',
        fileFormat: 'PDF',
        fileSizeLabel: '940 KB',
        notes: 'All thyroid markers within healthy range.',
      ),
    ]);

    _medicationReminders.addAll([
      const MedicationReminderModel(
        id: 'rem_1',
        medicineName: 'Amlodipine 5 mg',
        dosage: '1 tablet',
        scheduleLabel: 'Daily · After Breakfast',
        timeLabel: '08:30 AM',
        isActive: true,
        takenToday: true,
        instructions: 'Take with a full glass of water.',
      ),
      const MedicationReminderModel(
        id: 'rem_2',
        medicineName: 'Omega-3 Fish Oil 1000 mg',
        dosage: '1 capsule',
        scheduleLabel: 'Daily · With Dinner',
        timeLabel: '08:00 PM',
        isActive: true,
        takenToday: false,
        instructions: 'Best absorbed alongside a main meal.',
      ),
      const MedicationReminderModel(
        id: 'rem_3',
        medicineName: 'Vitamin D3 60,000 IU',
        dosage: '1 softgel',
        scheduleLabel: 'Weekly · Sunday Lunch',
        timeLabel: '01:00 PM',
        isActive: true,
        takenToday: false,
        instructions: 'Take once weekly for 8 weeks.',
      ),
    ]);

    _healthMeasurements.addAll([
      const HealthMeasurementModel(
        id: 'hm_1',
        type: 'Blood Pressure',
        value: '122/79',
        unit: 'mmHg',
        status: 'Normal',
        recordedAtLabel: 'Today · 7:45 AM',
        notes: 'Measured seated after 5 min rest.',
      ),
      const HealthMeasurementModel(
        id: 'hm_2',
        type: 'Heart Rate',
        value: '72',
        unit: 'bpm',
        status: 'Normal',
        recordedAtLabel: 'Today · 7:46 AM',
      ),
      const HealthMeasurementModel(
        id: 'hm_3',
        type: 'Fasting Blood Sugar',
        value: '94',
        unit: 'mg/dL',
        status: 'Healthy',
        recordedAtLabel: 'Yesterday · 7:15 AM',
      ),
      const HealthMeasurementModel(
        id: 'hm_4',
        type: 'Body Weight',
        value: '69.4',
        unit: 'kg',
        status: 'Stable',
        recordedAtLabel: 'Oct 15, 2026',
      ),
      const HealthMeasurementModel(
        id: 'hm_5',
        type: 'Oxygen Saturation (SpO2)',
        value: '98',
        unit: '%',
        status: 'Normal',
        recordedAtLabel: 'Oct 14, 2026',
      ),
    ]);

    _todayLifestyle = const LifestyleLogModel(
      steps: 5640,
      stepsGoal: 8000,
      waterGlasses: 5,
      waterGoal: 8,
      sleepHours: 7.5,
      sleepGoal: 8.0,
      activeMinutes: 35,
      mood: 'Energized',
    );

    _healthArticles.addAll([
      const HealthArticleModel(
        id: 'art_1',
        title: 'Daily Habits for Healthy Blood Pressure',
        category: 'Heart Health',
        readTime: '4 min read',
        author: 'Dr. Sandeep Kunwar',
        dateLabel: 'Oct 14, 2026',
        summary:
            'Small, consistent changes in sodium intake, walking routines, and sleep quality can noticeably support cardiovascular health.',
        keyTakeaways: [
          'Aim for at least 30 minutes of brisk walking five days a week.',
          'Keep daily sodium under 2,000 mg by limiting packaged snacks.',
          'Check blood pressure at the same time each morning after resting 5 minutes.',
        ],
        paragraphs: [
          'Managing borderline or elevated blood pressure starts with everyday choices rather than drastic diets. Consistency in hydration, physical activity, and mindful salt reduction creates measurable improvements within weeks.',
          'Tracking home readings in a structured log helps your cardiologist distinguish temporary stress spikes from sustained patterns, leading to better-tailored care.',
        ],
      ),
      const HealthArticleModel(
        id: 'art_2',
        title: 'Seasonal Allergies vs. Viral Flu: Knowing When to See a Doctor',
        category: 'Preventive Care',
        readTime: '3 min read',
        author: 'Dr. Prakash Sharma',
        dateLabel: 'Oct 09, 2026',
        summary:
            'Learn the key differences between pollen allergies and seasonal respiratory infections so you know which specialist to consult.',
        keyTakeaways: [
          'Itchy eyes and clear sneezing without fever often point toward seasonal allergies.',
          'High fever, body aches, or persistent cough warrant a General Physician visit.',
          'Stay hydrated and avoid self-medicating with antibiotics.',
        ],
        paragraphs: [
          'Changing weather in Kathmandu Valley often triggers overlapping allergy and viral symptoms. Observing symptom onset, fever presence, and duration helps guide safe care.',
          'If breathing difficulty, high fever lasting beyond three days, or chest discomfort occurs, consult a doctor promptly.',
        ],
      ),
      const HealthArticleModel(
        id: 'art_3',
        title: 'Understanding Your Annual Lipid Profile & Blood Sugar Numbers',
        category: 'Diagnostics',
        readTime: '5 min read',
        author: 'Dr. Subash Bhattarai',
        dateLabel: 'Sep 30, 2026',
        summary:
            'A patient-friendly walkthrough of HDL, LDL, triglycerides, and fasting glucose so you feel prepared before your consultation.',
        keyTakeaways: [
          'Fast 10–12 hours (water allowed) before a standard lipid and fasting glucose test.',
          'Higher HDL helps protect arteries, while elevated LDL may need diet or medical review.',
          'Store lab reports digitally to track trends year over year.',
        ],
        paragraphs: [
          'Routine preventive blood panels reveal silent risk factors long before symptoms appear. Reviewing both HDL and LDL ratios together with lifestyle factors provides the most accurate picture.',
          'Bring previous lab results to every follow-up so your physician can evaluate trends over time.',
        ],
      ),
      const HealthArticleModel(
        id: 'art_4',
        title: 'Restorative Sleep Hygiene for Busy Schedules',
        category: 'Mental Wellness',
        readTime: '4 min read',
        author: 'Dr. Pramod Acharya',
        dateLabel: 'Sep 22, 2026',
        summary:
            'Practical evening wind-down routines to improve deep sleep duration and daytime focus.',
        keyTakeaways: [
          'Keep consistent sleep and wake times, even on weekends.',
          'Dim bright screens 45 minutes before bed and limit caffeine after 2 PM.',
          'Consult a clinician if insomnia persists beyond three weeks.',
        ],
        paragraphs: [
          'Quality sleep underpins immune resilience, emotional regulation, and blood pressure stability. Most adults function best with 7 to 8 hours of uninterrupted rest.',
          'Creating a predictable wind-down signal—such as light reading or slow breathing—helps cue your body for deeper rest.',
        ],
      ),
    ]);

    _vaccinations.addAll([
      const VaccinationReminderModel(
        id: 'vac_1',
        vaccineName: 'Seasonal Influenza (Flu Shot)',
        doseInfo: 'Annual Dose',
        dueDateLabel: 'Nov 10, 2026',
        status: 'Due Soon',
        clinicName: 'HAMS Hospital Immunization Clinic',
        notes: 'Recommended before peak winter season.',
      ),
      const VaccinationReminderModel(
        id: 'vac_2',
        vaccineName: 'Tetanus & Diphtheria (Tdap) Booster',
        doseInfo: '10-Year Booster',
        dueDateLabel: 'Mar 15, 2027',
        status: 'Upcoming',
        clinicName: 'Patan Hospital Preventive Clinic',
      ),
      const VaccinationReminderModel(
        id: 'vac_3',
        vaccineName: 'Hepatitis B Series',
        doseInfo: 'Dose 3 of 3',
        dueDateLabel: 'Jan 18, 2026',
        status: 'Completed',
        clinicName: 'Norvic International Hospital',
      ),
    ]);

    _healthInsurance = const HealthInsuranceModel(
      providerName: 'Nepal Health Shield Plus',
      policyNumber: 'NHSP-2026-884210',
      memberId: 'ARG-MEM-44912',
      planType: 'Family Comprehensive Floater',
      validUntil: 'Dec 31, 2026',
      coverageAmountNpr: 500000,
      usedAmountNpr: 42000,
      emergencyHelpline: '+977 01-5550911',
      coveredMembers: [
        'Aarav Adhikari (Primary)',
        'Sarita Adhikari (Mother)',
        'Ramesh Adhikari (Father)',
      ],
    );

    _emergencyContacts.addAll([
      const EmergencyContactModel(
        id: 'emg_1',
        name: 'Sarita Adhikari',
        relation: 'Mother',
        phone: '9841000099',
        isPrimary: true,
      ),
      const EmergencyContactModel(
        id: 'emg_2',
        name: 'Ramesh Adhikari',
        relation: 'Father',
        phone: '9841000082',
      ),
      const EmergencyContactModel(
        id: 'emg_3',
        name: 'HAMS 24/7 Emergency Desk',
        relation: 'Hospital ER',
        phone: '01-4377404',
      ),
    ]);

    _symptomGuidanceList.addAll([
      const SymptomGuidanceModel(
        id: 'sym_1',
        symptomName: 'Chest Discomfort or Palpitations',
        bodyArea: 'Chest & Heart',
        recommendedSpecialty: 'Cardiologist',
        specialtyCategory: 'Cardiology',
        guidanceSummary:
            'Recurring heart racing, mild exertion discomfort, or elevated blood pressure readings are best reviewed by a Cardiologist.',
        selfCareTips: [
          'Sit calmly, avoid strenuous exertion, and log your pulse and BP if possible.',
          'Bring a list of current medications to your appointment.',
        ],
        urgentCareWarning:
            'Seek immediate 24/7 emergency care if you experience crushing chest pain, shortness of breath, fainting, or pain spreading to the arm/jaw.',
      ),
      const SymptomGuidanceModel(
        id: 'sym_2',
        symptomName: 'Skin Rash, Acne, or Persistent Itching',
        bodyArea: 'Skin & Hair',
        recommendedSpecialty: 'Dermatologist',
        specialtyCategory: 'Dermatology',
        guidanceSummary:
            'New rashes, allergic hives, persistent acne, or skin irritation should be evaluated by a Dermatologist.',
        selfCareTips: [
          'Avoid harsh fragranced soaps and scratching the affected area.',
          'Note any new cosmetics, detergents, or foods introduced recently.',
        ],
        urgentCareWarning:
            'Seek urgent care immediately if a rash comes with facial/lip swelling or difficulty breathing.',
      ),
      const SymptomGuidanceModel(
        id: 'sym_3',
        symptomName: 'Recurring Headaches or Dizziness',
        bodyArea: 'Head & Nerves',
        recommendedSpecialty: 'Neurologist',
        specialtyCategory: 'Neurology',
        guidanceSummary:
            'Frequent migraines, tingling sensations, or recurring vertigo are commonly evaluated by a Neurologist.',
        selfCareTips: [
          'Rest in a quiet, dimly lit space and stay hydrated.',
          'Track trigger patterns such as sleep changes, screen time, or skipped meals.',
        ],
        urgentCareWarning:
            'Seek emergency medical help for sudden severe “thunderclap” headache, slurred speech, weakness on one side, or vision loss.',
      ),
      const SymptomGuidanceModel(
        id: 'sym_4',
        symptomName: 'Fever, Fatigue, or Seasonal Cold',
        bodyArea: 'General Health',
        recommendedSpecialty: 'General Physician',
        specialtyCategory: 'General',
        guidanceSummary:
            'General wellness checks, persistent fever, fatigue, or viral symptoms are ideal to start with a General Physician.',
        selfCareTips: [
          'Drink plenty of clean fluids or oral rehydration solution and get adequate rest.',
          'Monitor temperature every 6 hours and note symptom duration.',
        ],
        urgentCareWarning:
            'Seek prompt urgent care for persistent high fever above 103°F, severe dehydration, or confusion.',
      ),
      const SymptomGuidanceModel(
        id: 'sym_5',
        symptomName: 'Joint Pain, Backache, or Sports Injury',
        bodyArea: 'Bones & Joints',
        recommendedSpecialty: 'Orthopedic Surgeon',
        specialtyCategory: 'Orthopedics',
        guidanceSummary:
            'Joint stiffness, sprains, back pain, or movement limitation can be assessed by an Orthopedic specialist.',
        selfCareTips: [
          'Rest the affected joint and avoid heavy lifting until evaluated.',
          'Apply a wrapped cold pack for 15 minutes if swollen after minor strain.',
        ],
        urgentCareWarning:
            'Seek urgent care if you cannot bear weight, notice visible deformity, or have numbness in legs.',
      ),
      const SymptomGuidanceModel(
        id: 'sym_6',
        symptomName: 'Sore Throat, Sinus Pressure, or Earache',
        bodyArea: 'Ear, Nose & Throat',
        recommendedSpecialty: 'ENT Specialist',
        specialtyCategory: 'ENT',
        guidanceSummary:
            'Persistent ear discomfort, sinus congestion, or hoarse voice is best assessed by an ENT Specialist.',
        selfCareTips: [
          'Use warm saline gargles and steam inhalation for mild nasal congestion.',
          'Avoid inserting objects into the ear canal.',
        ],
        urgentCareWarning:
            'Seek immediate care if you experience trouble swallowing saliva, neck swelling, or severe breathing difficulty.',
      ),
      const SymptomGuidanceModel(
        id: 'sym_7',
        symptomName: 'Acidity, Bloating, or Stomach Discomfort',
        bodyArea: 'Digestive System',
        recommendedSpecialty: 'Gastroenterologist',
        specialtyCategory: 'Gastroenterology',
        guidanceSummary:
            'Ongoing acid reflux, abdominal discomfort, or digestive irregularity can be reviewed by a Gastroenterologist.',
        selfCareTips: [
          'Eat smaller, balanced meals and avoid lying flat immediately after dinner.',
          'Limit very spicy, oily foods and excess caffeine.',
        ],
        urgentCareWarning:
            'Seek emergency evaluation for severe sudden abdominal pain, persistent vomiting, or black/bloody stools.',
      ),
      const SymptomGuidanceModel(
        id: 'sym_8',
        symptomName: 'Blurred Vision, Dry Eyes, or Eye Strain',
        bodyArea: 'Eyes & Vision',
        recommendedSpecialty: 'Ophthalmologist',
        specialtyCategory: 'Ophthalmology',
        guidanceSummary:
            'Changes in vision sharpness, eye redness, or prolonged screen strain should be checked by an Ophthalmologist.',
        selfCareTips: [
          'Follow the 20-20-20 screen break rule and avoid rubbing irritated eyes.',
        ],
        urgentCareWarning:
            'Seek urgent eye care for sudden vision loss, flashes of light, chemical exposure, or eye trauma.',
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
    String? phone,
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
    if (phone != null &&
        phone.trim().isNotEmpty &&
        _currentUser != null &&
        _currentUser!.role == AppRole.doctor) {
      final updatedUser = _currentUser!.copyWith(phone: phone.trim());
      _currentUser = updatedUser;
      final accIdx = _accounts.indexWhere((a) => a.id == updatedUser.id);
      if (accIdx != -1) {
        _accounts[accIdx] = updatedUser;
      }
    }
    notifyListeners();
  }

  void updateDoctorAvailability({
    required String doctorId,
    required Set<int> availableWeekdays,
    required Set<String> unavailableSlots,
    int? fee,
    String? workingHoursLabel,
    List<String>? breakPeriods,
    Set<String>? unavailableDates,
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
      workingHoursLabel: workingHoursLabel ?? doc.workingHoursLabel,
      breakPeriods: breakPeriods != null
          ? List<String>.from(breakPeriods)
          : doc.breakPeriods,
      unavailableDates: unavailableDates != null
          ? Set<String>.from(unavailableDates)
          : doc.unavailableDates,
    );
    notifyListeners();
  }

  // -------------------- APPOINTMENTS & PAYMENTS --------------------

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
    String? bookedForName,
    String? bookedForRelation,
    PaymentMethod paymentMethod = PaymentMethod.cash,
    String? hospitalOverride,
  }) {
    final user = _currentUser;
    final tokenNum = 15 + _queues.length;
    final tokenCode = 'A-${tokenNum.toString().padLeft(2, '0')}';
    final paymentStatus = paymentMethod.isDigital
        ? PaymentStatus.paid
        : PaymentStatus.payAtClinic;
    final hospitalName = (hospitalOverride != null &&
            hospitalOverride.trim().isNotEmpty)
        ? hospitalOverride.trim()
        : doctor.hospital;

    final appointment = AppointmentModel(
      id: 'apt_${DateTime.now().millisecondsSinceEpoch}',
      doctorId: doctor.id,
      doctorName: doctor.name,
      doctorSpecialty: doctor.specialty,
      hospital: hospitalName,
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
      bookedForName: bookedForName,
      bookedForRelation: bookedForRelation,
      paymentMethod: paymentMethod,
      paymentStatus: paymentStatus,
      queueToken: tokenCode,
    );
    _appointments.insert(0, appointment);

    final txn = PaymentTransactionModel(
      id: 'txn_${DateTime.now().millisecondsSinceEpoch}',
      appointmentId: appointment.id,
      doctorName: doctor.name,
      hospital: hospitalName,
      patientName: appointment.attendeeName,
      consultationFee: doctor.fee,
      bookingFee: 0,
      discount: 0,
      method: paymentMethod,
      status: paymentStatus,
      date: DateTime.now(),
      referenceCode:
          'ARG-${paymentMethod.name.toUpperCase()}-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
    );
    _transactions.insert(0, txn);

    _queues.insert(
      0,
      QueueStatusModel(
        appointmentId: appointment.id,
        doctorName: doctor.name,
        hospital: hospitalName,
        department: '${doctor.category} OPD',
        roomNumber: 'OPD Room ${201 + (_queues.length % 12)}',
        yourNumber: tokenNum,
        currentServingNumber: (tokenNum - 4).clamp(1, tokenNum),
        estimatedMinutesPerPatient: 6,
        checkInTimeLabel: timeSlot,
      ),
    );

    _notifications.insert(
      0,
      AppNotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}_pay',
        title: paymentMethod.isDigital
            ? 'Payment Confirmed'
            : 'Pay at Clinic Selected',
        message:
            'NPR ${doctor.formattedFee} (${paymentMethod.label}) recorded for ${doctor.name}.',
        timeLabel: 'Just now',
        isRead: false,
        targetRole: AppRole.patient,
        relatedAppointmentId: appointment.id,
        category: NotificationCategory.payment,
      ),
    );

    _notifications.insert(
      0,
      AppNotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}_p',
        title: 'Appointment Requested',
        message:
            'Your booking with ${doctor.name} at $timeSlot has been submitted (Token $tokenCode).',
        timeLabel: 'Just now',
        isRead: false,
        targetRole: AppRole.patient,
        relatedAppointmentId: appointment.id,
        category: NotificationCategory.appointment,
      ),
    );
    _notifications.insert(
      0,
      AppNotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}_d',
        title: 'New Appointment Request',
        message:
            '${appointment.attendeeName} requested an appointment at $timeSlot.',
        timeLabel: 'Just now',
        isRead: false,
        targetRole: AppRole.doctor,
        relatedAppointmentId: appointment.id,
        category: NotificationCategory.appointment,
      ),
    );
    notifyListeners();
    return appointment;
  }

  void rescheduleAppointment({
    required String appointmentId,
    required DateTime newDate,
    required String newTimeSlot,
  }) {
    final idx = _appointments.indexWhere((a) => a.id == appointmentId);
    if (idx == -1) return;
    final old = _appointments[idx];
    _appointments[idx] = old.copyWith(
      date: DateUtils.dateOnly(newDate),
      timeSlot: newTimeSlot,
      status: AppointmentStatus.pending,
    );
    _notifications.insert(
      0,
      AppNotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}_resch',
        title: 'Appointment Rescheduled',
        message:
            'Your visit with ${old.doctorName} was moved to $newTimeSlot.',
        timeLabel: 'Just now',
        isRead: false,
        targetRole: AppRole.patient,
        relatedAppointmentId: appointmentId,
        category: NotificationCategory.appointment,
      ),
    );
    notifyListeners();
  }

  void cancelAppointment(String appointmentId, {String? reason}) {
    final idx = _appointments.indexWhere((a) => a.id == appointmentId);
    if (idx == -1) return;
    final apt = _appointments[idx];
    _appointments[idx] = apt.copyWith(
      status: AppointmentStatus.cancelled,
      cancellationReason: reason?.trim() ?? '',
      paymentStatus: apt.paymentStatus == PaymentStatus.paid
          ? PaymentStatus.refunded
          : apt.paymentStatus,
    );
    _notifications.insert(
      0,
      AppNotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}_can',
        title: 'Appointment Cancelled',
        message: 'Your appointment with ${apt.doctorName} has been cancelled.',
        timeLabel: 'Just now',
        isRead: false,
        targetRole: AppRole.patient,
        relatedAppointmentId: apt.id,
        category: NotificationCategory.appointment,
      ),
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
        category: NotificationCategory.appointment,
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
        category: NotificationCategory.appointment,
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

  PaymentTransactionModel? transactionForAppointment(String appointmentId) {
    final match = _transactions.where((t) => t.appointmentId == appointmentId);
    return match.isNotEmpty ? match.first : null;
  }

  // -------------------- FAMILY MANAGEMENT --------------------

  void addFamilyMember(FamilyMemberModel member) {
    _familyMembers.insert(0, member);
    notifyListeners();
  }

  void updateFamilyMember(FamilyMemberModel updated) {
    final idx = _familyMembers.indexWhere((m) => m.id == updated.id);
    if (idx == -1) return;
    _familyMembers[idx] = updated;
    notifyListeners();
  }

  void removeFamilyMember(String id) {
    _familyMembers.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  // -------------------- QUEUE MANAGEMENT --------------------

  QueueStatusModel? queueForAppointment(String appointmentId) {
    final match = _queues.where((q) => q.appointmentId == appointmentId);
    return match.isNotEmpty ? match.first : null;
  }

  void advanceDemoQueue(String appointmentId) {
    final idx = _queues.indexWhere((q) => q.appointmentId == appointmentId);
    if (idx == -1) return;
    final q = _queues[idx];
    if (q.currentServingNumber < q.yourNumber) {
      final next = q.currentServingNumber + 1;
      _queues[idx] = q.copyWith(currentServingNumber: next);
      if (q.yourNumber - next <= 2 && q.notifyWhenNear) {
        _notifications.insert(
          0,
          AppNotificationModel(
            id: 'notif_${DateTime.now().millisecondsSinceEpoch}_q',
            title: 'Queue Update: ${q.yourTokenLabel}',
            message: next == q.yourNumber
                ? 'It is now your turn at ${q.roomNumber} (${q.doctorName}).'
                : 'Now serving A-${next.toString().padLeft(2, '0')}. Only ${q.yourNumber - next} ahead of you.',
            timeLabel: 'Just now',
            isRead: false,
            targetRole: AppRole.patient,
            relatedAppointmentId: appointmentId,
            category: NotificationCategory.queue,
          ),
        );
      }
      notifyListeners();
    }
  }

  void toggleQueueNotification(String appointmentId, bool enabled) {
    final idx = _queues.indexWhere((q) => q.appointmentId == appointmentId);
    if (idx == -1) return;
    _queues[idx] = _queues[idx].copyWith(notifyWhenNear: enabled);
    notifyListeners();
  }

  // -------------------- REVIEWS & MESSAGING --------------------

  List<DoctorReviewModel> reviewsForDoctor(String doctorId) {
    return _doctorReviews.where((r) => r.doctorId == doctorId).toList();
  }

  List<DoctorReviewModel> get myReviewHistory {
    return _doctorReviews.where((r) => r.isCurrentUser).toList();
  }

  void addDoctorReview({
    required DoctorModel doctor,
    required int rating,
    required String comment,
  }) {
    final review = DoctorReviewModel(
      id: 'rev_${DateTime.now().millisecondsSinceEpoch}',
      doctorId: doctor.id,
      doctorName: doctor.name,
      patientName: _currentUser?.fullName ?? 'Aarav Adhikari',
      rating: rating,
      comment: comment.trim(),
      dateLabel: 'Just now',
      isCurrentUser: true,
    );
    _doctorReviews.insert(0, review);

    final docIdx = _doctors.indexWhere((d) => d.id == doctor.id);
    if (docIdx != -1) {
      final d = _doctors[docIdx];
      final totalReviews = d.reviews + 1;
      final newRating = ((d.rating * d.reviews) + rating) / totalReviews;
      _doctors[docIdx] = d.copyWith(
        reviews: totalReviews,
        rating: double.parse(newRating.toStringAsFixed(1)),
      );
    }
    notifyListeners();
  }

  List<ChatMessageModel> messagesForDoctor(String doctorId) {
    return _chatMessages.where((m) => m.doctorId == doctorId).toList();
  }

  void sendChatMessage({
    required String doctorId,
    required String text,
    required bool isFromPatient,
  }) {
    final clean = text.trim();
    if (clean.isEmpty) return;
    final senderName = isFromPatient
        ? (_currentUser?.fullName ?? 'Aarav Adhikari')
        : (currentDoctorProfile?.name ?? 'Doctor');

    _chatMessages.add(
      ChatMessageModel(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        doctorId: doctorId,
        senderName: senderName,
        isFromPatient: isFromPatient,
        text: clean,
        timestampLabel: 'Just now',
      ),
    );
    notifyListeners();
  }

  // -------------------- UPLOADED REPORTS & MEDICATION REMINDERS --------------------

  void addUploadedReport(UploadedReportModel report) {
    _uploadedReports.insert(0, report);
    notifyListeners();
  }

  void toggleMedicationReminderActive(String id, bool active) {
    final idx = _medicationReminders.indexWhere((r) => r.id == id);
    if (idx == -1) return;
    _medicationReminders[idx] =
        _medicationReminders[idx].copyWith(isActive: active);
    notifyListeners();
  }

  void toggleMedicationTakenToday(String id) {
    final idx = _medicationReminders.indexWhere((r) => r.id == id);
    if (idx == -1) return;
    final current = _medicationReminders[idx];
    _medicationReminders[idx] =
        current.copyWith(takenToday: !current.takenToday);
    notifyListeners();
  }

  void addMedicationReminder(MedicationReminderModel reminder) {
    _medicationReminders.insert(0, reminder);
    notifyListeners();
  }

  // -------------------- HEALTH & WELLNESS --------------------

  void addHealthMeasurement(HealthMeasurementModel measurement) {
    _healthMeasurements.insert(0, measurement);
    notifyListeners();
  }

  void incrementWaterIntake() {
    _todayLifestyle = _todayLifestyle.copyWith(
      waterGlasses: (_todayLifestyle.waterGlasses + 1).clamp(0, 16),
    );
    notifyListeners();
  }

  void decrementWaterIntake() {
    _todayLifestyle = _todayLifestyle.copyWith(
      waterGlasses: (_todayLifestyle.waterGlasses - 1).clamp(0, 16),
    );
    notifyListeners();
  }

  void updateLifestyleLog({
    int? steps,
    double? sleepHours,
    int? activeMinutes,
    String? mood,
  }) {
    _todayLifestyle = _todayLifestyle.copyWith(
      steps: steps,
      sleepHours: sleepHours,
      activeMinutes: activeMinutes,
      mood: mood,
    );
    notifyListeners();
  }

  void addVaccinationReminder(VaccinationReminderModel item) {
    _vaccinations.insert(0, item);
    notifyListeners();
  }

  void markVaccinationCompleted(String id) {
    final idx = _vaccinations.indexWhere((v) => v.id == id);
    if (idx == -1) return;
    _vaccinations[idx] = _vaccinations[idx].copyWith(status: 'Completed');
    notifyListeners();
  }

  void updateHealthInsurance(HealthInsuranceModel updated) {
    _healthInsurance = updated;
    notifyListeners();
  }

  void addEmergencyContact(EmergencyContactModel contact) {
    if (contact.isPrimary) {
      for (int i = 0; i < _emergencyContacts.length; i++) {
        _emergencyContacts[i] =
            _emergencyContacts[i].copyWith(isPrimary: false);
      }
    }
    _emergencyContacts.insert(0, contact);
    notifyListeners();
  }

  void removeEmergencyContact(String id) {
    _emergencyContacts.removeWhere((c) => c.id == id);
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

  void markNotificationRead(String id) {
    final idx = _notifications.indexWhere((n) => n.id == id);
    if (idx == -1 || _notifications[idx].isRead) return;
    _notifications[idx] = _notifications[idx].copyWith(isRead: true);
    notifyListeners();
  }

  void markAllNotificationsRead(AppRole role) {
    for (int i = 0; i < _notifications.length; i++) {
      if (_notifications[i].targetRole == role && !_notifications[i].isRead) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
      }
    }
    notifyListeners();
  }

  void clearReadNotifications(AppRole role) {
    _notifications.removeWhere((n) => n.targetRole == role && n.isRead);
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

  void setMedicationRemindersEnabled(bool value) {
    _medicationRemindersEnabled = value;
    notifyListeners();
  }

  void setQueueAlertsEnabled(bool value) {
    _queueAlertsEnabled = value;
    notifyListeners();
  }

  void setPaymentAlertsEnabled(bool value) {
    _paymentAlertsEnabled = value;
    notifyListeners();
  }

  void setSelectedLanguage(String language) {
    _selectedLanguage = language;
    notifyListeners();
  }

  void setAppearanceDensity(String density) {
    _appearanceDensity = density;
    notifyListeners();
  }

  void setLargeTextEnabled(bool value) {
    _largeTextEnabled = value;
    notifyListeners();
  }

  void setHighContrastBordersEnabled(bool value) {
    _highContrastBordersEnabled = value;
    notifyListeners();
  }

  void setReducedMotionEnabled(bool value) {
    _reducedMotionEnabled = value;
    notifyListeners();
  }
}
