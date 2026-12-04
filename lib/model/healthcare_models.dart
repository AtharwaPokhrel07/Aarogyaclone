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
  });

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

class AppNotificationModel {
  final String id;
  final String title;
  final String message;
  final String timeLabel;
  final bool isRead;
  final AppRole targetRole;
  final String? relatedAppointmentId;

  const AppNotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.timeLabel,
    required this.isRead,
    required this.targetRole,
    this.relatedAppointmentId,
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
    );
  }
}
