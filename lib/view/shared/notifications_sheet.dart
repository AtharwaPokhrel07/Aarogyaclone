import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/app_role.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'aarogya_theme.dart';
import 'notifications_screen.dart';

void showAarogyaNotificationsSheet(BuildContext context, AppRole role) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return Consumer<AppStateViewModel>(
        builder: (context, state, _) {
          final items = state.notificationsFor(role);
          final hasUnread = items.any((n) => !n.isRead);

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.7,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AarogyaColors.border,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Notifications',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AarogyaColors.dark,
                            ),
                          ),
                        ),
                        if (hasUnread)
                          TextButton(
                            onPressed: () => state.markAllNotificationsRead(role),
                            child: const Text(
                              'Mark all read',
                              style: TextStyle(
                                color: AarogyaColors.teal,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        IconButton(
                          onPressed: () => Navigator.pop(sheetContext),
                          icon: const Icon(Icons.close, color: AarogyaColors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (items.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 32),
                        child: Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.notifications_none_rounded,
                                size: 48,
                                color: AarogyaColors.grey,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'No new notifications',
                                style: TextStyle(
                                  color: AarogyaColors.grey,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      Flexible(
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: items.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return InkWell(
                              onTap: () => state.markNotificationRead(item.id),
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                                                  decoration:
                                                      const BoxDecoration(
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
                                              fontSize: 13,
                                              color: AarogyaColors.grey,
                                              height: 1.45,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            item.timeLabel,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: AarogyaColors.teal,
                                              fontWeight: FontWeight.w500,
                                            ),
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
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(sheetContext);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => NotificationsScreen(role: role),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.notifications_active_outlined,
                          size: 18,
                          color: AarogyaColors.blue,
                        ),
                        label: const Text(
                          'Open Notifications Center',
                          style: TextStyle(
                            color: AarogyaColors.blue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AarogyaColors.border),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
