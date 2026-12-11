import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/app_role.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/doctor/doctor_appointment_detail_screen.dart';
import 'package:aarogya/view/patient/appointment_detail_screen.dart';
import 'package:aarogya/view/patient/medication_reminders_screen.dart';
import 'package:aarogya/view/patient/payments_screen.dart';
import 'package:aarogya/view/patient/queue_status_screen.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'aarogya_theme.dart';

IconData notificationCategoryIcon(NotificationCategory category) {
  return switch (category) {
    NotificationCategory.appointment => Icons.calendar_today_outlined,
    NotificationCategory.payment => Icons.payments_outlined,
    NotificationCategory.queue => Icons.confirmation_number_outlined,
    NotificationCategory.medication => Icons.medication_outlined,
    NotificationCategory.general => Icons.notifications_none_rounded,
  };
}

class NotificationsScreen extends StatefulWidget {
  final AppRole role;

  const NotificationsScreen({super.key, required this.role});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  String _selectedFilter = 'All';

  static const List<String> _filters = [
    'All',
    'Unread',
    'Appointments',
    'Queue',
    'Medication',
    'Payments',
    'General',
  ];

  void _handleNotificationTap(
    BuildContext context,
    AppStateViewModel state,
    AppNotificationModel item,
  ) {
    state.markNotificationRead(item.id);

    if (item.category == NotificationCategory.queue &&
        widget.role == AppRole.patient) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => QueueStatusScreen(
            initialAppointmentId: item.relatedAppointmentId,
          ),
        ),
      );
      return;
    }

    if (item.category == NotificationCategory.medication &&
        widget.role == AppRole.patient) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const MedicationRemindersScreen()),
      );
      return;
    }

    if (item.category == NotificationCategory.payment &&
        widget.role == AppRole.patient) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PaymentHistoryScreen()),
      );
      return;
    }

    if (item.relatedAppointmentId != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => widget.role == AppRole.doctor
              ? DoctorAppointmentDetailScreen(
                  appointmentId: item.relatedAppointmentId!,
                )
              : AppointmentDetailScreen(
                  appointmentId: item.relatedAppointmentId!,
                ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();
    final all = state.notificationsFor(widget.role);
    final hasUnread = all.any((n) => !n.isRead);
    final hasRead = all.any((n) => n.isRead);

    final filtered = all.where((item) {
      if (_selectedFilter == 'All') return true;
      if (_selectedFilter == 'Unread') return !item.isRead;
      return item.category.label == _selectedFilter;
    }).toList();

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
        actions: [
          if (hasUnread)
            TextButton(
              onPressed: () => state.markAllNotificationsRead(widget.role),
              child: const Text(
                'Read all',
                style: TextStyle(
                  color: AarogyaColors.teal,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filters.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final filter = _filters[index];
                final selected = _selectedFilter == filter;
                return ChoiceChip(
                  label: Text(filter),
                  selected: selected,
                  selectedColor: AarogyaColors.blue,
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: selected ? AarogyaColors.blue : AarogyaColors.border,
                  ),
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AarogyaColors.grey,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => setState(() => _selectedFilter = filter),
                );
              },
            ),
          ),
          if (hasRead)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => state.clearReadNotifications(widget.role),
                  child: const Text(
                    'Clear read notifications',
                    style: TextStyle(fontSize: 12.5, color: AarogyaColors.grey),
                  ),
                ),
              ),
            ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 68,
                            height: 68,
                            decoration: BoxDecoration(
                              color: AarogyaColors.lightBlue,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.notifications_none_rounded,
                              size: 34,
                              color: AarogyaColors.blue,
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'No notifications here',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Appointment reminders, queue updates, and medication alerts will appear here.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13.5,
                              color: AarogyaColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return InkWell(
                        onTap: () =>
                            _handleNotificationTap(context, state, item),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: aarogyaCardDecoration(
                            color: item.isRead
                                ? Colors.white
                                : AarogyaColors.lightTeal.withAlpha(110),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: item.isRead
                                      ? AarogyaColors.lightBlue
                                      : AarogyaColors.lightTeal,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  notificationCategoryIcon(item.category),
                                  color: item.isRead
                                      ? AarogyaColors.blue
                                      : AarogyaColors.teal,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            item.title,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              color: AarogyaColors.dark,
                                            ),
                                          ),
                                        ),
                                        if (!item.isRead)
                                          Container(
                                            width: 8,
                                            height: 8,
                                            decoration: const BoxDecoration(
                                              color: AarogyaColors.teal,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      item.message,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        color: AarogyaColors.grey,
                                        height: 1.45,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        Text(
                                          item.category.label,
                                          style: const TextStyle(
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w600,
                                            color: AarogyaColors.blue,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          '· ${item.timeLabel}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: AarogyaColors.teal,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
