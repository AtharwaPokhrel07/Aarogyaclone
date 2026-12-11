


import 'app_role.dart';

class AppAccount {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String password;
  final AppRole role;
  final String? doctorId;
  final String gender;
  final String dateOfBirth;
  final String bloodGroup;
  final String address;
  final String emergencyContact;
  final String allergies;

  const AppAccount({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.password,
    required this.role,
    this.doctorId,
    this.gender = 'Not specified',
    this.dateOfBirth = 'Not specified',
    this.bloodGroup = 'O+',
    this.address = 'Kathmandu, Nepal',
    this.emergencyContact = '',
    this.allergies = 'None reported',
  });

  String get fullName {
    final combined = '$firstName $lastName'.trim();
    return combined.isEmpty ? 'User' : combined;
  }

  String get greetingName {
    if (role == AppRole.doctor) {
      final base = fullName;
      return base.startsWith('Dr.') ? base : 'Dr. $base';
    }
    return firstName.trim().isEmpty ? fullName : firstName.trim();
  }

  AppAccount copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? password,
    AppRole? role,
    String? doctorId,
    String? gender,
    String? dateOfBirth,
    String? bloodGroup,
    String? address,
    String? emergencyContact,
    String? allergies,
  }) {
    return AppAccount(
      id: id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      role: role ?? this.role,
      doctorId: doctorId ?? this.doctorId,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      address: address ?? this.address,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      allergies: allergies ?? this.allergies,
    );
  }
}

class RegistrationDraft {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String password;
  final AppRole role;

  const RegistrationDraft({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.password,
    required this.role,
  });
}

class DoctorModel {
  final String id;
  final String name;
  final String specialty;
  final String category;
  final String qualification;
  final String experience;
  final String nmcNumber;
  final String hospital;
  final String city;
  final double rating;
  final int reviews;
  final int fee;
  final String bio;
  final String image;
  final Set<int> availableWeekdays;
  final List<String> morningSlots;
  final List<String> afternoonSlots;
  final Set<String> unavailableSlots;
  final String availabilityLabel;
  final String workingHoursLabel;
  final List<String> breakPeriods;
  final Set<String> unavailableDates;

  const DoctorModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.category,
    required this.qualification,
    required this.experience,
    required this.nmcNumber,
    required this.hospital,
    required this.city,
    required this.rating,
    required this.reviews,
    required this.fee,
    required this.bio,
    this.image = 'assets/images/profile.png',
    required this.availableWeekdays,
    required this.morningSlots,
    required this.afternoonSlots,
    required this.unavailableSlots,
    required this.availabilityLabel,
    this.workingHoursLabel = '10:00 AM – 4:00 PM',
    this.breakPeriods = const ['12:00 PM – 2:00 PM (Lunch Break)'],
    this.unavailableDates = const {},
  });

  String get formattedFee => fee.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );

  Map<String, dynamic> toLegacyMap() {
    return {
      'id': id,
      'name': name,
      'specialty': specialty,
      'category': category,
      'qualification': qualification,
      'experience': experience,
      'nmcNumber': nmcNumber,
      'hospital': hospital,
      'city': city,
      'rating': rating,
      'reviews': reviews,
      'availability': availabilityLabel,
      'fee': fee,
      'price': formattedFee,
      'bio': bio,
      'image': image,
      'availableWeekdays': availableWeekdays.toList(),
      'morningSlots': morningSlots,
      'afternoonSlots': afternoonSlots,
      'unavailableSlots': unavailableSlots.toList(),
      'workingHoursLabel': workingHoursLabel,
      'breakPeriods': breakPeriods,
      'unavailableDates': unavailableDates.toList(),
    };
  }

  DoctorModel copyWith({
    String? name,
    String? specialty,
    String? category,
    String? qualification,
    String? experience,
    String? nmcNumber,
    String? hospital,
    String? city,
    double? rating,
    int? reviews,
    int? fee,
    String? bio,
    String? image,
    Set<int>? availableWeekdays,
    List<String>? morningSlots,
    List<String>? afternoonSlots,
    Set<String>? unavailableSlots,
    String? availabilityLabel,
    String? workingHoursLabel,
    List<String>? breakPeriods,
    Set<String>? unavailableDates,
  }) {
    return DoctorModel(
      id: id,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      category: category ?? this.category,
      qualification: qualification ?? this.qualification,
      experience: experience ?? this.experience,
      nmcNumber: nmcNumber ?? this.nmcNumber,
      hospital: hospital ?? this.hospital,
      city: city ?? this.city,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      fee: fee ?? this.fee,
      bio: bio ?? this.bio,
      image: image ?? this.image,
      availableWeekdays: availableWeekdays ?? this.availableWeekdays,
      morningSlots: morningSlots ?? this.morningSlots,
      afternoonSlots: afternoonSlots ?? this.afternoonSlots,
      unavailableSlots: unavailableSlots ?? this.unavailableSlots,
      availabilityLabel: availabilityLabel ?? this.availabilityLabel,
      workingHoursLabel: workingHoursLabel ?? this.workingHoursLabel,
      breakPeriods: breakPeriods ?? this.breakPeriods,
      unavailableDates: unavailableDates ?? this.unavailableDates,
    );
  }
}

class HospitalModel {
  final String id;
  final String name;
  final String city;
  final String address;
  final double distanceKm;
  final String phone;
  final double rating;
  final int reviews;
  final List<String> departments;
  final bool isEmergency24x7;
  final int bedCount;
  final String description;

  const HospitalModel({
    required this.id,
    required this.name,
    required this.city,
    required this.address,
    required this.distanceKm,
    required this.phone,
    required this.rating,
    required this.reviews,
    required this.departments,
    required this.isEmergency24x7,
    required this.bedCount,
    required this.description,
  });
}

enum AppointmentStatus {
  pending,
  confirmed,
  completed,
  cancelled,
  declined;

  String get label => switch (this) {
        AppointmentStatus.pending => 'Pending',
        AppointmentStatus.confirmed => 'Confirmed',
        AppointmentStatus.completed => 'Completed',
        AppointmentStatus.cancelled => 'Cancelled',
        AppointmentStatus.declined => 'Declined',
      };
}

enum PaymentMethod {
  cash,
  esewa,
  khalti,
  fonepay,
  card;

  String get label => switch (this) {
        PaymentMethod.cash => 'Cash at Clinic',
        PaymentMethod.esewa => 'eSewa Digital Wallet',
        PaymentMethod.khalti => 'Khalti Wallet',
        PaymentMethod.fonepay => 'Fonepay QR',
        PaymentMethod.card => 'Debit / Credit Card',
      };

  String get subtitle => switch (this) {
        PaymentMethod.cash => 'Pay directly at hospital reception',
        PaymentMethod.esewa => 'Instant digital checkout (gateway ready)',
        PaymentMethod.khalti => 'Fast digital wallet checkout (gateway ready)',
        PaymentMethod.fonepay => 'Scan bank QR at checkout (gateway ready)',
        PaymentMethod.card => 'Visa / Mastercard / SCT (gateway ready)',
      };

  bool get isDigital => this != PaymentMethod.cash;
}

enum PaymentStatus {
  paid,
  payAtClinic,
  pending,
  refunded;

  String get label => switch (this) {
        PaymentStatus.paid => 'Paid',
        PaymentStatus.payAtClinic => 'Pay at Clinic',
        PaymentStatus.pending => 'Pending',
        PaymentStatus.refunded => 'Refunded',
      };
}

class AppointmentModel {
  final String id;
  final String doctorId;
  final String doctorName;
  final String doctorSpecialty;
  final String hospital;
  final String patientId;
  final String patientName;
  final String patientPhone;
  final String patientAge;
  final String patientBloodGroup;
  final String reasonForVisit;
  final String doctorNotes;
  final DateTime date;
  final String timeSlot;
  final int fee;
  final AppointmentStatus status;
  final DateTime createdAt;
  final String? bookedForName;
  final String? bookedForRelation;
  final PaymentMethod paymentMethod;
  final PaymentStatus paymentStatus;
  final String? queueToken;
  final String cancellationReason;

  const AppointmentModel({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.doctorSpecialty,
    required this.hospital,
    required this.patientId,
    required this.patientName,
    required this.patientPhone,
    this.patientAge = '29 yrs',
    this.patientBloodGroup = 'O+',
    this.reasonForVisit = 'General Consultation',
    this.doctorNotes = '',
    required this.date,
    required this.timeSlot,
    required this.fee,
    required this.status,
    required this.createdAt,
    this.bookedForName,
    this.bookedForRelation,
    this.paymentMethod = PaymentMethod.cash,
    this.paymentStatus = PaymentStatus.payAtClinic,
    this.queueToken,
    this.cancellationReason = '',
  });

  String get attendeeName =>
      (bookedForName != null && bookedForName!.trim().isNotEmpty)
          ? bookedForName!
          : patientName;

  String get formattedFee => fee.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );

  AppointmentModel copyWith({
    DateTime? date,
    String? timeSlot,
    AppointmentStatus? status,
    String? reasonForVisit,
    String? doctorNotes,
    String? bookedForName,
    String? bookedForRelation,
    PaymentMethod? paymentMethod,
    PaymentStatus? paymentStatus,
    String? queueToken,
    String? cancellationReason,
  }) {
    return AppointmentModel(
      id: id,
      doctorId: doctorId,
      doctorName: doctorName,
      doctorSpecialty: doctorSpecialty,
      hospital: hospital,
      patientId: patientId,
      patientName: patientName,
      patientPhone: patientPhone,
      patientAge: patientAge,
      patientBloodGroup: patientBloodGroup,
      reasonForVisit: reasonForVisit ?? this.reasonForVisit,
      doctorNotes: doctorNotes ?? this.doctorNotes,
      date: date ?? this.date,
      timeSlot: timeSlot ?? this.timeSlot,
      fee: fee,
      status: status ?? this.status,
      createdAt: createdAt,
      bookedForName: bookedForName ?? this.bookedForName,
      bookedForRelation: bookedForRelation ?? this.bookedForRelation,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      queueToken: queueToken ?? this.queueToken,
      cancellationReason: cancellationReason ?? this.cancellationReason,
    );
  }
}

class PrescriptionModel {
  final String id;
  final String title;
  final String doctorName;
  final String hospital;
  final String dateLabel;
  final String diagnosis;
  final List<String> medicines;
  final String notes;

  const PrescriptionModel({
    required this.id,
    required this.title,
    required this.doctorName,
    required this.hospital,
    required this.dateLabel,
    required this.diagnosis,
    required this.medicines,
    required this.notes,
  });
}

class LabReportModel {
  final String id;
  final String title;
  final String labName;
  final String dateLabel;
  final String status;
  final String summary;
  final Map<String, String> keyMetrics;

  const LabReportModel({
    required this.id,
    required this.title,
    required this.labName,
    required this.dateLabel,
    required this.status,
    required this.summary,
    required this.keyMetrics,
  });
}

class MedicineInfoModel {
  final String id;
  final String name;
  final String genericName;
  final String category;
  final String dosageForm;
  final String strength;
  final int priceNpr;
  final String uses;
  final String dosageGuidance;
  final String sideEffects;
  final String precautions;
  final bool requiresPrescription;

  const MedicineInfoModel({
    required this.id,
    required this.name,
    required this.genericName,
    required this.category,
    required this.dosageForm,
    required this.strength,
    required this.priceNpr,
    required this.uses,
    required this.dosageGuidance,
    required this.sideEffects,
    required this.precautions,
    required this.requiresPrescription,
  });
}

enum NotificationCategory {
  appointment,
  payment,
  queue,
  medication,
  general;

  String get label => switch (this) {
        NotificationCategory.appointment => 'Appointments',
        NotificationCategory.payment => 'Payments',
        NotificationCategory.queue => 'Queue',
        NotificationCategory.medication => 'Medication',
        NotificationCategory.general => 'General',
      };
}

class AppNotificationModel {
  final String id;
  final String title;
  final String message;
  final String timeLabel;
  final bool isRead;
  final AppRole targetRole;
  final String? relatedAppointmentId;
  final NotificationCategory category;

  const AppNotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.timeLabel,
    required this.isRead,
    required this.targetRole,
    this.relatedAppointmentId,
    this.category = NotificationCategory.appointment,
  });

  AppNotificationModel copyWith({bool? isRead}) {
    return AppNotificationModel(
      id: id,
      title: title,
      message: message,
      timeLabel: timeLabel,
      isRead: isRead ?? this.isRead,
      targetRole: targetRole,
      relatedAppointmentId: relatedAppointmentId,
      category: category,
    );
  }
}

class PaymentTransactionModel {
  final String id;
  final String appointmentId;
  final String doctorName;
  final String hospital;
  final String patientName;
  final int consultationFee;
  final int bookingFee;
  final int discount;
  final PaymentMethod method;
  final PaymentStatus status;
  final DateTime date;
  final String referenceCode;

  const PaymentTransactionModel({
    required this.id,
    required this.appointmentId,
    required this.doctorName,
    required this.hospital,
    required this.patientName,
    required this.consultationFee,
    this.bookingFee = 0,
    this.discount = 0,
    required this.method,
    required this.status,
    required this.date,
    required this.referenceCode,
  });

  int get totalAmount => consultationFee + bookingFee - discount;

  String get formattedTotal => totalAmount.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );
}

class FamilyMemberModel {
  final String id;
  final String fullName;
  final String relation;
  final int age;
  final String gender;
  final String bloodGroup;
  final String phone;
  final String allergies;
  final String chronicConditions;
  final String emergencyNotes;

  const FamilyMemberModel({
    required this.id,
    required this.fullName,
    required this.relation,
    required this.age,
    required this.gender,
    required this.bloodGroup,
    this.phone = '',
    this.allergies = 'None reported',
    this.chronicConditions = 'None',
    this.emergencyNotes = '',
  });

  FamilyMemberModel copyWith({
    String? fullName,
    String? relation,
    int? age,
    String? gender,
    String? bloodGroup,
    String? phone,
    String? allergies,
    String? chronicConditions,
    String? emergencyNotes,
  }) {
    return FamilyMemberModel(
      id: id,
      fullName: fullName ?? this.fullName,
      relation: relation ?? this.relation,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      phone: phone ?? this.phone,
      allergies: allergies ?? this.allergies,
      chronicConditions: chronicConditions ?? this.chronicConditions,
      emergencyNotes: emergencyNotes ?? this.emergencyNotes,
    );
  }
}

class QueueStatusModel {
  final String appointmentId;
  final String doctorName;
  final String hospital;
  final String department;
  final String roomNumber;
  final int yourNumber;
  final int currentServingNumber;
  final int estimatedMinutesPerPatient;
  final String checkInTimeLabel;
  final bool notifyWhenNear;

  const QueueStatusModel({
    required this.appointmentId,
    required this.doctorName,
    required this.hospital,
    required this.department,
    required this.roomNumber,
    required this.yourNumber,
    required this.currentServingNumber,
    this.estimatedMinutesPerPatient = 6,
    this.checkInTimeLabel = '10:05 AM',
    this.notifyWhenNear = true,
  });

  String get yourTokenLabel => 'A-${yourNumber.toString().padLeft(2, '0')}';
  String get currentServingLabel =>
      'A-${currentServingNumber.toString().padLeft(2, '0')}';
  int get patientsAhead => (yourNumber - currentServingNumber).clamp(0, 99);
  int get estimatedWaitMinutes => patientsAhead * estimatedMinutesPerPatient;
  double get progress => yourNumber <= 0
      ? 1.0
      : (currentServingNumber / yourNumber).clamp(0.0, 1.0);

  String get statusStage {
    if (patientsAhead == 0) return 'Your Turn Now';
    if (patientsAhead <= 2) return 'Get Ready (Next Up)';
    return 'Waiting in Queue';
  }

  QueueStatusModel copyWith({
    int? currentServingNumber,
    bool? notifyWhenNear,
  }) {
    return QueueStatusModel(
      appointmentId: appointmentId,
      doctorName: doctorName,
      hospital: hospital,
      department: department,
      roomNumber: roomNumber,
      yourNumber: yourNumber,
      currentServingNumber: currentServingNumber ?? this.currentServingNumber,
      estimatedMinutesPerPatient: estimatedMinutesPerPatient,
      checkInTimeLabel: checkInTimeLabel,
      notifyWhenNear: notifyWhenNear ?? this.notifyWhenNear,
    );
  }
}

class DoctorReviewModel {
  final String id;
  final String doctorId;
  final String doctorName;
  final String patientName;
  final int rating;
  final String comment;
  final String dateLabel;
  final bool isCurrentUser;

  const DoctorReviewModel({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.patientName,
    required this.rating,
    required this.comment,
    required this.dateLabel,
    this.isCurrentUser = false,
  });
}

class ChatMessageModel {
  final String id;
  final String doctorId;
  final String senderName;
  final bool isFromPatient;
  final String text;
  final String timestampLabel;

  const ChatMessageModel({
    required this.id,
    required this.doctorId,
    required this.senderName,
    required this.isFromPatient,
    required this.text,
    required this.timestampLabel,
  });
}

class UploadedReportModel {
  final String id;
  final String title;
  final String category;
  final String facilityName;
  final String dateLabel;
  final String fileFormat;
  final String fileSizeLabel;
  final String notes;

  const UploadedReportModel({
    required this.id,
    required this.title,
    required this.category,
    required this.facilityName,
    required this.dateLabel,
    this.fileFormat = 'PDF',
    this.fileSizeLabel = '1.2 MB',
    this.notes = '',
  });
}

class MedicationReminderModel {
  final String id;
  final String medicineName;
  final String dosage;
  final String scheduleLabel;
  final String timeLabel;
  final bool isActive;
  final bool takenToday;
  final String instructions;

  const MedicationReminderModel({
    required this.id,
    required this.medicineName,
    required this.dosage,
    required this.scheduleLabel,
    required this.timeLabel,
    this.isActive = true,
    this.takenToday = false,
    this.instructions = '',
  });

  MedicationReminderModel copyWith({
    bool? isActive,
    bool? takenToday,
  }) {
    return MedicationReminderModel(
      id: id,
      medicineName: medicineName,
      dosage: dosage,
      scheduleLabel: scheduleLabel,
      timeLabel: timeLabel,
      isActive: isActive ?? this.isActive,
      takenToday: takenToday ?? this.takenToday,
      instructions: instructions,
    );
  }
}

class HealthMeasurementModel {
  final String id;
  final String type;
  final String value;
  final String unit;
  final String status;
  final String recordedAtLabel;
  final String notes;

  const HealthMeasurementModel({
    required this.id,
    required this.type,
    required this.value,
    required this.unit,
    required this.status,
    required this.recordedAtLabel,
    this.notes = '',
  });
}

class LifestyleLogModel {
  final int steps;
  final int stepsGoal;
  final int waterGlasses;
  final int waterGoal;
  final double sleepHours;
  final double sleepGoal;
  final int activeMinutes;
  final String mood;

  const LifestyleLogModel({
    required this.steps,
    this.stepsGoal = 8000,
    required this.waterGlasses,
    this.waterGoal = 8,
    required this.sleepHours,
    this.sleepGoal = 8.0,
    required this.activeMinutes,
    required this.mood,
  });

  LifestyleLogModel copyWith({
    int? steps,
    int? waterGlasses,
    double? sleepHours,
    int? activeMinutes,
    String? mood,
  }) {
    return LifestyleLogModel(
      steps: steps ?? this.steps,
      stepsGoal: stepsGoal,
      waterGlasses: waterGlasses ?? this.waterGlasses,
      waterGoal: waterGoal,
      sleepHours: sleepHours ?? this.sleepHours,
      sleepGoal: sleepGoal,
      activeMinutes: activeMinutes ?? this.activeMinutes,
      mood: mood ?? this.mood,
    );
  }
}

class HealthArticleModel {
  final String id;
  final String title;
  final String category;
  final String readTime;
  final String author;
  final String dateLabel;
  final String summary;
  final List<String> keyTakeaways;
  final List<String> paragraphs;

  const HealthArticleModel({
    required this.id,
    required this.title,
    required this.category,
    required this.readTime,
    required this.author,
    required this.dateLabel,
    required this.summary,
    required this.keyTakeaways,
    required this.paragraphs,
  });
}

class VaccinationReminderModel {
  final String id;
  final String vaccineName;
  final String doseInfo;
  final String dueDateLabel;
  final String status; // Upcoming, Due Soon, Completed
  final String clinicName;
  final String notes;

  const VaccinationReminderModel({
    required this.id,
    required this.vaccineName,
    required this.doseInfo,
    required this.dueDateLabel,
    required this.status,
    required this.clinicName,
    this.notes = '',
  });

  VaccinationReminderModel copyWith({String? status}) {
    return VaccinationReminderModel(
      id: id,
      vaccineName: vaccineName,
      doseInfo: doseInfo,
      dueDateLabel: dueDateLabel,
      status: status ?? this.status,
      clinicName: clinicName,
      notes: notes,
    );
  }
}

class HealthInsuranceModel {
  final String providerName;
  final String policyNumber;
  final String memberId;
  final String planType;
  final String validUntil;
  final int coverageAmountNpr;
  final int usedAmountNpr;
  final String emergencyHelpline;
  final List<String> coveredMembers;

  const HealthInsuranceModel({
    required this.providerName,
    required this.policyNumber,
    required this.memberId,
    required this.planType,
    required this.validUntil,
    required this.coverageAmountNpr,
    required this.usedAmountNpr,
    required this.emergencyHelpline,
    required this.coveredMembers,
  });

  int get remainingAmountNpr =>
      (coverageAmountNpr - usedAmountNpr).clamp(0, coverageAmountNpr);

  HealthInsuranceModel copyWith({
    String? providerName,
    String? policyNumber,
    String? memberId,
    String? planType,
    String? validUntil,
    String? emergencyHelpline,
  }) {
    return HealthInsuranceModel(
      providerName: providerName ?? this.providerName,
      policyNumber: policyNumber ?? this.policyNumber,
      memberId: memberId ?? this.memberId,
      planType: planType ?? this.planType,
      validUntil: validUntil ?? this.validUntil,
      coverageAmountNpr: coverageAmountNpr,
      usedAmountNpr: usedAmountNpr,
      emergencyHelpline: emergencyHelpline ?? this.emergencyHelpline,
      coveredMembers: coveredMembers,
    );
  }
}

class EmergencyContactModel {
  final String id;
  final String name;
  final String relation;
  final String phone;
  final bool isPrimary;

  const EmergencyContactModel({
    required this.id,
    required this.name,
    required this.relation,
    required this.phone,
    this.isPrimary = false,
  });

  EmergencyContactModel copyWith({
    String? name,
    String? relation,
    String? phone,
    bool? isPrimary,
  }) {
    return EmergencyContactModel(
      id: id,
      name: name ?? this.name,
      relation: relation ?? this.relation,
      phone: phone ?? this.phone,
      isPrimary: isPrimary ?? this.isPrimary,
    );
  }
}

class SymptomGuidanceModel {
  final String id;
  final String symptomName;
  final String bodyArea;
  final String recommendedSpecialty;
  final String specialtyCategory;
  final String guidanceSummary;
  final List<String> selfCareTips;
  final String urgentCareWarning;

  const SymptomGuidanceModel({
    required this.id,
    required this.symptomName,
    required this.bodyArea,
    required this.recommendedSpecialty,
    required this.specialtyCategory,
    required this.guidanceSummary,
    required this.selfCareTips,
    required this.urgentCareWarning,
  });
}
