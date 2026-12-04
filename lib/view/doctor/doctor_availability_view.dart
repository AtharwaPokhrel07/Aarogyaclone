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
  late TextEditingController _feeController;
  String? _loadedDoctorId;

  @override
  void initState() {
    super.initState();
    _workingDays = {};
    _blockedSlots = {};
    _feeController = TextEditingController();
  }

  @override
  void dispose() {
    _feeController.dispose();
    super.dispose();
  }

  void _syncFromDoctor(AppStateViewModel state) {
    final doc = state.currentDoctorProfile;
    if (doc == null || _loadedDoctorId == doc.id) return;
    _loadedDoctorId = doc.id;
    _workingDays = Set<int>.from(doc.availableWeekdays);
    _blockedSlots = Set<String>.from(doc.unavailableSlots);
    _feeController.text = doc.fee.toString();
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
            'Manage clinic days and open consultation slots at ${doc.hospital}',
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
                  'Tap days to toggle availability',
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
