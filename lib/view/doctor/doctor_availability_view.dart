import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class DoctorAvailabilityView extends StatefulWidget {
  const DoctorAvailabilityView({super.key});

  @override
  State<DoctorAvailabilityView> createState() => _DoctorAvailabilityViewState();
}

class _DoctorAvailabilityViewState extends State<DoctorAvailabilityView> {
  static const List<Map<String, dynamic>> _weekdays = [
    {'id': DateTime.sunday, 'label': 'Sun'},
    {'id': DateTime.monday, 'label': 'Mon'},
    {'id': DateTime.tuesday, 'label': 'Tue'},
    {'id': DateTime.wednesday, 'label': 'Wed'},
    {'id': DateTime.thursday, 'label': 'Thu'},
    {'id': DateTime.friday, 'label': 'Fri'},
    {'id': DateTime.saturday, 'label': 'Sat'},
  ];

  late Set<int> _workingDays;
  late Set<String> _blockedSlots;
  late List<String> _breakPeriods;
  late Set<String> _unavailableDates;
  late TextEditingController _feeController;
  late TextEditingController _hoursController;
  String? _loadedDoctorId;

  @override
  void initState() {
    super.initState();
    _workingDays = {};
    _blockedSlots = {};
    _breakPeriods = [];
    _unavailableDates = {};
    _feeController = TextEditingController();
    _hoursController = TextEditingController();
  }

  @override
  void dispose() {
    _feeController.dispose();
    _hoursController.dispose();
    super.dispose();
  }

  void _syncFromDoctor(AppStateViewModel state) {
    final doc = state.currentDoctorProfile;
    if (doc == null || _loadedDoctorId == doc.id) return;
    _loadedDoctorId = doc.id;
    _workingDays = Set<int>.from(doc.availableWeekdays);
    _blockedSlots = Set<String>.from(doc.unavailableSlots);
    _breakPeriods = List<String>.from(doc.breakPeriods);
    _unavailableDates = Set<String>.from(doc.unavailableDates);
    _feeController.text = doc.fee.toString();
    _hoursController.text = doc.workingHoursLabel;
  }

  void _addBreakDialog() {
    final controller = TextEditingController(text: '1:00 PM - 2:00 PM');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Add Break Period',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Break Window',
            hintText: 'e.g. 1:00 PM - 2:00 PM',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isNotEmpty && !_breakPeriods.contains(text)) {
                setState(() => _breakPeriods.add(text));
              }
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AarogyaColors.teal,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickUnavailableDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 180)),
    );
    if (picked == null) return;
    final formatted = formatReadableDate(picked);
    setState(() => _unavailableDates.add(formatted));
  }

  void _saveAvailability(AppStateViewModel state) {
    final doc = state.currentDoctorProfile;
    if (doc == null) return;
    if (_workingDays.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one working day'),
        ),
      );
      return;
    }

    final parsedFee = int.tryParse(_feeController.text.trim());
    if (parsedFee == null || parsedFee < 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid consultation fee (min NPR 100)'),
        ),
      );
      return;
    }

    state.updateDoctorAvailability(
      doctorId: doc.id,
      availableWeekdays: _workingDays,
      unavailableSlots: _blockedSlots,
      fee: parsedFee,
      workingHoursLabel: _hoursController.text.trim().isEmpty
          ? doc.workingHoursLabel
          : _hoursController.text.trim(),
      breakPeriods: _breakPeriods,
      unavailableDates: _unavailableDates,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Availability schedule updated for patient bookings'),
      ),
    );
  }

  Widget _buildSlotGrid(List<String> slots) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: slots.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 42,
      ),
      itemBuilder: (context, index) {
        final slot = slots[index];
        final isOpen = !_blockedSlots.contains(slot);
        return InkWell(
          onTap: () {
            setState(() {
              if (isOpen) {
                _blockedSlots.add(slot);
              } else {
                _blockedSlots.remove(slot);
              }
            });
          },
          borderRadius: BorderRadius.circular(11),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isOpen
                  ? AarogyaColors.lightTeal
                  : const Color(0xFFEFF3F7),
              borderRadius: BorderRadius.circular(11),
              border: Border.all(
                color: isOpen ? AarogyaColors.teal : AarogyaColors.border,
              ),
            ),
            child: Text(
              slot,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isOpen
                    ? AarogyaColors.successText
                    : AarogyaColors.mutedIcon,
                decoration: isOpen ? null : TextDecoration.lineThrough,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();
    _syncFromDoctor(state);
    final doc = state.currentDoctorProfile;

    if (doc == null) {
      return const Center(child: Text('Doctor profile unavailable'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Availability & Schedule',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Manage clinic days, working hours, breaks, and slots at ${doc.hospital}',
            style: const TextStyle(fontSize: 14, color: AarogyaColors.grey),
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Working Days',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Tap days to toggle weekly availability',
                  style: TextStyle(fontSize: 12.5, color: AarogyaColors.grey),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _weekdays.map((day) {
                    final id = day['id'] as int;
                    final label = day['label'] as String;
                    final active = _workingDays.contains(id);
                    return InkWell(
                      onTap: () {
                        setState(() {
                          if (active) {
                            _workingDays.remove(id);
                          } else {
                            _workingDays.add(id);
                          }
                        });
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 48,
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: active ? AarogyaColors.blue : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: active
                                ? AarogyaColors.blue
                                : AarogyaColors.border,
                          ),
                        ),
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: active ? Colors.white : AarogyaColors.grey,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Daily Working Hours',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _hoursController,
                  decoration: InputDecoration(
                    hintText: 'e.g. 9:30 AM - 4:30 PM',
                    prefixIcon: const Icon(
                      Icons.access_time_outlined,
                      color: AarogyaColors.teal,
                    ),
                    filled: true,
                    fillColor: AarogyaColors.background,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AarogyaColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AarogyaColors.teal,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Time Slots',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Green slots are open for booking; tap a slot to block/unblock',
                  style: TextStyle(fontSize: 12.5, color: AarogyaColors.grey),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Morning Session',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AarogyaColors.grey,
                  ),
                ),
                const SizedBox(height: 10),
                _buildSlotGrid(doc.morningSlots),
                const SizedBox(height: 18),
                const Text(
                  'Afternoon Session',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AarogyaColors.grey,
                  ),
                ),
                const SizedBox(height: 10),
                _buildSlotGrid(doc.afternoonSlots),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Break Periods',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _addBreakDialog,
                      icon: const Icon(
                        Icons.add,
                        size: 18,
                        color: AarogyaColors.teal,
                      ),
                      label: const Text(
                        'Add Break',
                        style: TextStyle(
                          color: AarogyaColors.teal,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                if (_breakPeriods.isEmpty)
                  const Text(
                    'No break windows configured.',
                    style: TextStyle(fontSize: 13, color: AarogyaColors.grey),
                  )
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _breakPeriods
                        .map(
                          (b) => Chip(
                            label: Text(
                              b,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AarogyaColors.dark,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            backgroundColor: AarogyaColors.lightBlue,
                            side: BorderSide.none,
                            deleteIcon: const Icon(Icons.close, size: 16),
                            onDeleted: () {
                              setState(() => _breakPeriods.remove(b));
                            },
                          ),
                        )
                        .toList(),
                  ),
                const SizedBox(height: 14),
                const Divider(height: 1, color: AarogyaColors.border),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Unavailable Dates / Leave',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _pickUnavailableDate,
                      icon: const Icon(
                        Icons.event_busy_outlined,
                        size: 18,
                        color: AarogyaColors.blue,
                      ),
                      label: const Text(
                        'Block Date',
                        style: TextStyle(
                          color: AarogyaColors.blue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                if (_unavailableDates.isEmpty)
                  const Text(
                    'No upcoming leave dates blocked.',
                    style: TextStyle(fontSize: 13, color: AarogyaColors.grey),
                  )
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _unavailableDates
                        .map(
                          (d) => Chip(
                            label: Text(
                              d,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AarogyaColors.dangerText,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            backgroundColor: AarogyaColors.dangerBg,
                            side: BorderSide.none,
                            deleteIcon: const Icon(
                              Icons.close,
                              size: 16,
                              color: AarogyaColors.dangerText,
                            ),
                            onDeleted: () {
                              setState(() => _unavailableDates.remove(d));
                            },
                          ),
                        )
                        .toList(),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Consultation Fee (NPR)',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _feeController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    prefixText: 'NPR ',
                    filled: true,
                    fillColor: AarogyaColors.background,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AarogyaColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AarogyaColors.teal,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () => _saveAvailability(state),
              style: ElevatedButton.styleFrom(
                backgroundColor: AarogyaColors.teal,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Save Availability',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
