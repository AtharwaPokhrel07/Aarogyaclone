import 'package:flutter/material.dart';
import 'package:aarogya/model/healthcare_models.dart';

class AarogyaColors {
  static const Color background = Color(0xFFF5F7F9);
  static const Color blue = Color(0xFF2196E5);
  static const Color blueAlt = Color(0xFF2196D5);
  static const Color teal = Color(0xFF2DB7AB);
  static const Color tealAuth = Color(0xFF30B8AD);
  static const Color dark = Color(0xFF141D30);
  static const Color grey = Color(0xFF687C98);
  static const Color border = Color(0xFFDCE4EE);
  static const Color lightBlue = Color(0xFFEDF4FD);
  static const Color lightTeal = Color(0xFFEAFBF7);
  static const Color mutedIcon = Color(0xFF94A5BD);
  static const Color warningBg = Color(0xFFFFF6E5);
  static const Color warningText = Color(0xFFB7791F);
  static const Color dangerBg = Color(0xFFFDECEC);
  static const Color dangerText = Color(0xFFC53030);
  static const Color successText = Color(0xFF00877B);
}

BoxDecoration aarogyaCardDecoration({
  double radius = 18,
  Color color = Colors.white,
  Color borderColor = AarogyaColors.border,
}) {
  return BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: borderColor),
    boxShadow: const [
      BoxShadow(
        color: Color(0x08000000),
        blurRadius: 8,
        offset: Offset(0, 3),
      ),
    ],
  );
}

String formatReadableDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}

String relativeDayBadge(DateTime date) {
  final now = DateUtils.dateOnly(DateTime.now());
  final target = DateUtils.dateOnly(date);
  final diff = target.difference(now).inDays;
  if (diff == 0) return 'Today';
  if (diff == 1) return 'Tomorrow';
  if (diff > 1) return 'In $diff days';
  if (diff == -1) return 'Yesterday';
  return formatReadableDate(date);
}

class StatusBadge extends StatelessWidget {
  final AppointmentStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg) = switch (status) {
      AppointmentStatus.pending => (
          AarogyaColors.warningBg,
          AarogyaColors.warningText,
        ),
      AppointmentStatus.confirmed => (
          AarogyaColors.lightTeal,
          AarogyaColors.successText,
        ),
      AppointmentStatus.completed => (
          AarogyaColors.lightBlue,
          AarogyaColors.blue,
        ),
      AppointmentStatus.cancelled => (
          AarogyaColors.dangerBg,
          AarogyaColors.dangerText,
        ),
      AppointmentStatus.declined => (
          AarogyaColors.dangerBg,
          AarogyaColors.dangerText,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: fg,
        ),
      ),
    );
  }
}
