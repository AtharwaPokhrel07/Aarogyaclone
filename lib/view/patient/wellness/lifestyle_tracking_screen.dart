import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class LifestyleTrackingScreen extends StatelessWidget {
  const LifestyleTrackingScreen({super.key});

  static const List<String> _moods = [
    'Energized',
    'Calm',
    'Focused',
    'Tired',
    'Stressed',
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();
    final log = state.todayLifestyle;
    final stepsProgress = (log.steps / log.stepsGoal).clamp(0.0, 1.0);
    final waterProgress = (log.waterGlasses / log.waterGoal).clamp(0.0, 1.0);
    final sleepProgress = (log.sleepHours / log.sleepGoal).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Lifestyle & Daily Activity',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AarogyaColors.lightBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.directions_walk_rounded,
                        color: AarogyaColors.blue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Daily Steps',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          Text(
                            '${log.steps} / ${log.stepsGoal} steps · ${log.activeMinutes} active mins',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AarogyaColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        state.updateLifestyleLog(
                          steps: log.steps + 500,
                          activeMinutes: log.activeMinutes + 5,
                        );
                      },
                      child: const Text(
                        '+500',
                        style: TextStyle(
                          color: AarogyaColors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: stepsProgress,
                    minHeight: 9,
                    backgroundColor: AarogyaColors.background,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AarogyaColors.blue),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AarogyaColors.lightTeal,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.water_drop_outlined,
                        color: AarogyaColors.teal,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Hydration Tracker',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          Text(
                            '${log.waterGlasses} of ${log.waterGoal} glasses today',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AarogyaColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: state.decrementWaterIntake,
                      icon: const Icon(
                        Icons.remove_circle_outline,
                        color: AarogyaColors.grey,
                      ),
                    ),
                    IconButton(
                      onPressed: state.incrementWaterIntake,
                      icon: const Icon(
                        Icons.add_circle_outline,
                        color: AarogyaColors.teal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: waterProgress,
                    minHeight: 9,
                    backgroundColor: AarogyaColors.background,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AarogyaColors.teal),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AarogyaColors.lightBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.bedtime_outlined,
                        color: AarogyaColors.blue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Sleep Duration',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          Text(
                            '${log.sleepHours.toStringAsFixed(1)} hrs / ${log.sleepGoal.toStringAsFixed(0)} hrs target',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AarogyaColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        final next = log.sleepHours >= 9.0
                            ? 6.5
                            : log.sleepHours + 0.5;
                        state.updateLifestyleLog(sleepHours: next);
                      },
                      child: const Text(
                        '+0.5h',
                        style: TextStyle(
                          color: AarogyaColors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: sleepProgress,
                    minHeight: 9,
                    backgroundColor: AarogyaColors.background,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AarogyaColors.blue),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: aarogyaCardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Daily Mood & Energy Check-In',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _moods.map((mood) {
                    final selected = log.mood == mood;
                    return ChoiceChip(
                      label: Text(mood),
                      selected: selected,
                      selectedColor: AarogyaColors.teal,
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: selected
                            ? AarogyaColors.teal
                            : AarogyaColors.border,
                      ),
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : AarogyaColors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => state.updateLifestyleLog(mood: mood),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
