
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/app_role.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/patient/family_management_screen.dart';
import 'package:aarogya/view/patient/payment_checkout_screen.dart';
import 'package:aarogya/view/shared/notifications_sheet.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'home_screen.dart';

class BookAppointmentPage extends StatefulWidget {
  final Map<String, dynamic> doctor;
  final String? rescheduleAppointmentId;
  final String? initialHospital;
  final bool isFollowUp;

  const BookAppointmentPage({
    super.key,
    required this.doctor,
    this.rescheduleAppointmentId,
    this.initialHospital,
    this.isFollowUp = false,
  });

  @override
  State<BookAppointmentPage> createState() =>
      _BookAppointmentPageState();
}

class _BookAppointmentPageState
    extends State<BookAppointmentPage> {
  static const Color background = Color(0xFFF5F7F9);
  static const Color blue = Color(0xFF2196D5);
  static const Color teal = Color(0xFF2DB7AB);
  static const Color dark = Color(0xFF141D30);
  static const Color grey = Color(0xFF687C98);
  static const Color border = Color(0xFFDCE4EE);
  static const Color lightBlue = Color(0xFFEDF4FD);

  final DateTime today = DateUtils.dateOnly(DateTime.now());

  late DateTime displayedMonth;

  DateTime? selectedDate;
  String? selectedTime;
  FamilyMemberModel? selectedFamilyMember;
  final TextEditingController _reasonController = TextEditingController();

  final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  final List<String> weekdays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  final List<String> _defaultMorningSlots = [
    '10:00 AM',
    '10:20 AM',
    '10:40 AM',
    '11:00 AM',
    '11:20 AM',
    '11:40 AM',
  ];

  final List<String> _defaultAfternoonSlots = [
    '2:00 PM',
    '2:20 PM',
    '2:40 PM',
    '3:00 PM',
    '3:20 PM',
    '3:40 PM',
  ];

  final Set<String> _defaultUnavailableSlots = {
    '11:40 AM',
    '3:20 PM',
  };

  final Set<int> _defaultAvailableWeekdays = {
    DateTime.monday,
    DateTime.wednesday,
    DateTime.friday,
  };

  DoctorModel? _resolveLiveDoctor(BuildContext context) {
    final state = context.read<AppStateViewModel>();
    final id = widget.doctor['id']?.toString();
    if (id != null && id.isNotEmpty) {
      final byId = state.getDoctorById(id);
      if (byId != null) return byId;
    }
    return state.getDoctorByName(doctorName);
  }

  List<String> get morningSlots {
    final live = _resolveLiveDoctor(context);
    if (live != null) return live.morningSlots;
    final fromMap = widget.doctor['morningSlots'];
    if (fromMap is List) return fromMap.map((e) => e.toString()).toList();
    return _defaultMorningSlots;
  }

  List<String> get afternoonSlots {
    final live = _resolveLiveDoctor(context);
    if (live != null) return live.afternoonSlots;
    final fromMap = widget.doctor['afternoonSlots'];
    if (fromMap is List) return fromMap.map((e) => e.toString()).toList();
    return _defaultAfternoonSlots;
  }

  Set<String> get unavailableSlots {
    final live = _resolveLiveDoctor(context);
    if (live != null) return live.unavailableSlots;
    final fromMap = widget.doctor['unavailableSlots'];
    if (fromMap is List) return fromMap.map((e) => e.toString()).toSet();
    return _defaultUnavailableSlots;
  }

  Set<int> get availableWeekdays {
    final live = _resolveLiveDoctor(context);
    if (live != null) return live.availableWeekdays;
    final fromMap = widget.doctor['availableWeekdays'];
    if (fromMap is List) return fromMap.whereType<int>().toSet();
    return _defaultAvailableWeekdays;
  }

  @override
  void initState() {
    super.initState();

    displayedMonth = DateTime(
      today.year,
      today.month,
    );
    if (widget.isFollowUp) {
      _reasonController.text = 'Follow-up consultation';
    }
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  String get doctorName =>
      widget.doctor['name']?.toString() ?? 'Doctor';

  String get specialty =>
      widget.doctor['specialty']?.toString() ?? '';

  String get hospital =>
      widget.initialHospital ?? widget.doctor['hospital']?.toString() ?? '';

  String get qualification =>
      widget.doctor['qualification']?.toString() ?? '';

  String get experience =>
      widget.doctor['experience']?.toString() ?? '';

  String get profileImage =>
      widget.doctor['image']?.toString() ??
          'assets/images/profile.png';

  String get consultationFee {
    final fee = widget.doctor['fee'];

    if (fee is num) {
      return fee.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
            (match) => ',',
      );
    }

    return widget.doctor['price']?.toString() ?? '0';
  }

  bool isAvailableDate(DateTime date) {
    return !date.isBefore(today) &&
        availableWeekdays.contains(date.weekday);
  }

  bool isAvailableTime(String time) {
    if (selectedDate == null ||
        unavailableSlots.contains(time)) {
      return false;
    }

    final parts = time.split(' ');
    final clock = parts[0].split(':');

    int hour = int.parse(clock[0]);
    final minute = int.parse(clock[1]);

    if (parts[1] == 'PM' && hour != 12) {
      hour += 12;
    }

    if (parts[1] == 'AM' && hour == 12) {
      hour = 0;
    }

    final appointmentTime = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      hour,
      minute,
    );

    return appointmentTime.isAfter(DateTime.now());
  }

  String formatDate(DateTime date) {
    return '${date.day} ${months[date.month - 1]} '
        '${date.year}';
  }

  void changeMonth(int amount) {
    final newMonth = DateTime(
      displayedMonth.year,
      displayedMonth.month + amount,
    );

    final currentMonth = DateTime(
      today.year,
      today.month,
    );

    if (newMonth.isBefore(currentMonth)) {
      return;
    }

    setState(() {
      displayedMonth = newMonth;
    });
  }

  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: border),
      boxShadow: const [
        BoxShadow(
          color: Color(0x08000000),
          blurRadius: 8,
          offset: Offset(0, 3),
        ),
      ],
    );
  }

  void showNotifications() {
    showAarogyaNotificationsSheet(context, AppRole.patient);
  }

  Widget buildHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(
        4, 4, 16, 8,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back,
              color: dark,
              size: 26,
            ),
          ),
          const Expanded(
            child: Text(
              'Book Appointment',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: dark,
              ),
            ),
          ),
          Material(
            color: Colors.white,
            shape: const CircleBorder(
              side: BorderSide(color: border),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: showNotifications,
              child: const SizedBox(
                width: 42,
                height: 42,
                child: Icon(
                  Icons.notifications_none_rounded,
                  color: grey,
                  size: 26,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDoctorInformation() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 76,
                height: 88,
                child: Center(
                  child: Image.asset(
                    profileImage,
                    width: 68,
                    height: 68,
                    fit: BoxFit.contain,
                    errorBuilder: (
                        context,
                        error,
                        stackTrace,
                        ) {
                      return const Icon(
                        Icons.account_circle_outlined,
                        size: 68,
                        color: dark,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctorName,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: dark,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      specialty,
                      style: const TextStyle(
                        fontSize: 16,
                        color: grey,
                      ),
                    ),
                    if (qualification.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Text(
                        qualification,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: dark,
                        ),
                      ),
                    ],
                    if (experience.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Text(
                        experience,
                        style: const TextStyle(
                          fontSize: 14,
                          color: grey,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Icon(
                Icons.local_hospital_outlined,
                color: teal,
                size: 21,
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  hospital,
                  style: const TextStyle(
                    fontSize: 15,
                    color: grey,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Consultation Fee',
                  style: TextStyle(
                    fontSize: 15,
                    color: grey,
                  ),
                ),
              ),
              Text(
                'NPR $consultationFee / visit',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: dark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildMonthButton({
    required IconData icon,
    required VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(
        side: BorderSide(color: border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(
            icon,
            color: onTap == null
                ? const Color(0xFFBAC5D3)
                : grey,
            size: 24,
          ),
        ),
      ),
    );
  }

  Widget buildCalendarDay(DateTime date) {
    final bool isCurrentMonth =
        date.month == displayedMonth.month;

    final bool available =
        isCurrentMonth && isAvailableDate(date);

    final bool isSelected =
    DateUtils.isSameDay(selectedDate, date);

    return Material(
      color: isSelected
          ? blue
          : available
          ? Colors.white
          : background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(13),
        side: BorderSide(
          color: isSelected ? blue : border,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: available
            ? () {
          setState(() {
            selectedDate = date;
            selectedTime = null;
          });
        }
            : null,
        child: Center(
          child: Text(
            '${date.day}',
            style: TextStyle(
              fontSize: 15,
              fontWeight: isSelected
                  ? FontWeight.w600
                  : FontWeight.w400,
              color: isSelected
                  ? Colors.white
                  : available
                  ? dark
                  : const Color(0xFF94A5BD),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildCalendar() {
    final firstDay = DateTime(
      displayedMonth.year,
      displayedMonth.month,
      1,
    );

    final daysInMonth = DateUtils.getDaysInMonth(
      displayedMonth.year,
      displayedMonth.month,
    );

    final leadingDays = firstDay.weekday - 1;

    final totalCells =
        ((leadingDays + daysInMonth) / 7).ceil() * 7;

    final currentMonth = DateTime(
      today.year,
      today.month,
    );

    final canGoBack =
    displayedMonth.isAfter(currentMonth);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Appointment Date',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${months[displayedMonth.month - 1]} '
                      '${displayedMonth.year}',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: dark,
                  ),
                ),
              ),
              buildMonthButton(
                icon: Icons.arrow_back,
                onTap: canGoBack
                    ? () => changeMonth(-1)
                    : null,
              ),
              const SizedBox(width: 10),
              buildMonthButton(
                icon: Icons.arrow_forward,
                onTap: () => changeMonth(1),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: weekdays.map((day) {
              return Expanded(
                child: Center(
                  child: Text(
                    day,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: grey,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics:
            const NeverScrollableScrollPhysics(),
            itemCount: totalCells,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 5,
              mainAxisSpacing: 9,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (context, index) {
              final date = DateTime(
                displayedMonth.year,
                displayedMonth.month,
                index - leadingDays + 1,
              );

              return buildCalendarDay(date);
            },
          ),
        ],
      ),
    );
  }

  Widget buildTimeSlot(String time) {
    final available = isAvailableTime(time);
    final isSelected = selectedTime == time;

    return Material(
      color: isSelected
          ? lightBlue
          : available
          ? Colors.white
          : const Color(0xFFEFF3F7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(11),
        side: BorderSide(
          color: isSelected ? blue : border,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: available
            ? () {
          setState(() {
            selectedTime = time;
          });
        }
            : null,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              time,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected
                    ? FontWeight.w600
                    : FontWeight.w400,
                color: isSelected
                    ? blue
                    : available
                    ? dark
                    : const Color(0xFF94A5BD),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTimeGrid(List<String> slots) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: slots.length,
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 43,
      ),
      itemBuilder: (context, index) {
        return buildTimeSlot(slots[index]);
      },
    );
  }

  Widget buildTimeSelection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Time Slot',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
          if (selectedDate == null) ...[
            const SizedBox(height: 8),
            const Text(
              'Please select an appointment date first.',
              style: TextStyle(
                fontSize: 13,
                color: grey,
              ),
            ),
          ],
          const SizedBox(height: 16),
          const Text(
            'Morning',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: grey,
            ),
          ),
          const SizedBox(height: 10),
          buildTimeGrid(morningSlots),
          const SizedBox(height: 18),
          const Text(
            'Afternoon / Evening',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: grey,
            ),
          ),
          const SizedBox(height: 10),
          buildTimeGrid(afternoonSlots),
        ],
      ),
    );
  }

  Widget buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: grey,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: dark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPatientSelector() {
    if (widget.rescheduleAppointmentId != null) {
      return const SizedBox.shrink();
    }
    final state = context.watch<AppStateViewModel>();
    final family = state.familyMembers;
    final selfName = state.currentUser?.fullName ?? 'Myself';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Booking For',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: dark,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () async {
                  final added = await Navigator.push<FamilyMemberModel>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FamilyMemberFormScreen(),
                    ),
                  );
                  if (added != null && mounted) {
                    setState(() => selectedFamilyMember = added);
                  }
                },
                icon: const Icon(Icons.add, size: 17, color: teal),
                label: const Text(
                  'Add Family',
                  style: TextStyle(
                    color: teal,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(
                label: Text('$selfName (Self)'),
                selected: selectedFamilyMember == null,
                selectedColor: blue,
                backgroundColor: background,
                side: BorderSide(
                  color: selectedFamilyMember == null ? blue : border,
                ),
                labelStyle: TextStyle(
                  color: selectedFamilyMember == null ? Colors.white : dark,
                  fontWeight: FontWeight.w600,
                  fontSize: 12.5,
                ),
                onSelected: (_) => setState(() => selectedFamilyMember = null),
              ),
              ...family.map((member) {
                final selected = selectedFamilyMember?.id == member.id;
                return ChoiceChip(
                  label: Text('${member.fullName} (${member.relation})'),
                  selected: selected,
                  selectedColor: blue,
                  backgroundColor: background,
                  side: BorderSide(color: selected ? blue : border),
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : dark,
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                  ),
                  onSelected: (_) =>
                      setState(() => selectedFamilyMember = member),
                );
              }),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _reasonController,
            maxLines: 2,
            decoration: InputDecoration(
              hintText: 'Reason for visit or symptoms (optional)',
              hintStyle: const TextStyle(fontSize: 13.5, color: grey),
              filled: true,
              fillColor: background,
              contentPadding: const EdgeInsets.all(12),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: blue),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void confirmAppointment() {
    if (selectedDate == null ||
        selectedTime == null ||
        !isAvailableDate(selectedDate!) ||
        !isAvailableTime(selectedTime!)) {
      return;
    }

    if (widget.rescheduleAppointmentId != null) {
      context.read<AppStateViewModel>().rescheduleAppointment(
            appointmentId: widget.rescheduleAppointmentId!,
            newDate: selectedDate!,
            newTimeSlot: selectedTime!,
          );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Appointment rescheduled to ${formatDate(selectedDate!)} at $selectedTime',
          ),
        ),
      );
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const HomePage(initialIndex: 1),
        ),
        (route) => false,
      );
      return;
    }

    final liveDoctor = _resolveLiveDoctor(context) ??
        DoctorModel(
          id: widget.doctor['id']?.toString() ?? 'doc_custom',
          name: doctorName,
          specialty: specialty,
          category: widget.doctor['category']?.toString() ?? 'General',
          qualification: qualification,
          experience: experience,
          nmcNumber: widget.doctor['nmcNumber']?.toString() ?? 'NMC-0000',
          hospital: hospital,
          city: widget.doctor['city']?.toString() ?? 'Kathmandu',
          rating: (widget.doctor['rating'] as num?)?.toDouble() ?? 4.8,
          reviews: (widget.doctor['reviews'] as num?)?.toInt() ?? 10,
          fee: (widget.doctor['fee'] as num?)?.toInt() ?? 1000,
          bio: '',
          availableWeekdays: availableWeekdays,
          morningSlots: morningSlots,
          afternoonSlots: afternoonSlots,
          unavailableSlots: unavailableSlots,
          availabilityLabel: '',
        );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentCheckoutScreen(
          doctor: liveDoctor,
          selectedDate: selectedDate!,
          selectedTime: selectedTime!,
          hospital: hospital,
          reasonForVisit: _reasonController.text,
          bookedForName: selectedFamilyMember?.fullName,
          bookedForRelation: selectedFamilyMember?.relation,
        ),
      ),
    );
  }

  Widget buildConfirmationSection() {
    final canConfirm =
        selectedDate != null &&
            selectedTime != null &&
            isAvailableDate(selectedDate!) &&
            isAvailableTime(selectedTime!);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: border),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 10,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            16, 14, 16, 10,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Total Consultation Fee',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: dark,
                      ),
                    ),
                  ),
                  Text(
                    'NPR $consultationFee',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: blue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: canConfirm
                      ? confirmAppointment
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor:
                    const Color(0xFFA7CDE5),
                    disabledForegroundColor:
                    Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    widget.rescheduleAppointmentId != null
                        ? 'Save New Schedule'
                        : 'Continue to Payment',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  12, 8, 12, 20,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    buildDoctorInformation(),
                    if (widget.rescheduleAppointmentId == null) ...[
                      const SizedBox(height: 18),
                      buildPatientSelector(),
                    ],
                    const SizedBox(height: 18),
                    buildCalendar(),
                    const SizedBox(height: 18),
                    buildTimeSelection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar:
      buildConfirmationSection(),
    );
  }
}
