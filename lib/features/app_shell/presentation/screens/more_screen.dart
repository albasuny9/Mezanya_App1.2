import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mezanya/core/constants/app_colors.dart';
import 'package:mezanya/features/app_shell/presentation/screens/placeholder_screens.dart';
import 'package:mezanya/features/backup/backup_service.dart';
import 'package:mezanya/features/notifications/presentation/cubits/notification_cubit.dart';
import 'package:mezanya/features/notifications/presentation/cubits/notification_state.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المزيد')),
      body: BlocBuilder<NotificationCubit, NotificationState>(
        builder: (context, notifState) {
          final unread = notifState is NotificationLoaded
              ? notifState.unreadCount
              : 0;

          return ListView(
            children: [
              _NavTile(
                icon: Icons.tune,
                title: 'إعداد الميزانية',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const BudgetSetupPlaceholderScreen(),
                  ),
                ),
              ),
              _NavTile(
                icon: Icons.credit_card,
                title: 'الديون',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const DebtsLentScreen(),
                  ),
                ),
              ),
              _NavTile(
                icon: Icons.repeat,
                title: 'العمليات المتكررة',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const RecurringScreen(),
                  ),
                ),
              ),
              _NavTile(
                icon: Icons.category,
                title: 'الفئات',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CategoriesScreen(),
                  ),
                ),
              ),
              _NavTile(
                icon: Icons.flag,
                title: 'الأهداف',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const GoalsScreen(),
                  ),
                ),
              ),
              _NavTile(
                icon: Icons.receipt_long,
                title: 'السجلات',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const TransactionsListScreen(),
                  ),
                ),
              ),
              _NavTile(
                icon: Icons.notifications,
                title: 'الإشعارات',
                badge: unread > 0 ? '$unread' : null,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const NotificationsScreen(),
                  ),
                ),
              ),
              _NavTile(
                icon: Icons.settings,
                title: 'الإعدادات',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const SettingsScreen(),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.badge,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: kGreen),
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (badge != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: kAmber,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                badge!,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          const Icon(Icons.chevron_left),
        ],
      ),
      onTap: onTap,
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final backup = context.read<BackupService>();

    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.upload, color: kGreen),
            title: const Text('تصدير نسخة احتياطية'),
            onTap: () async {
              final json = await backup.exportJson();
              if (!context.mounted) return;
              showDialog<void>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('نسخة احتياطية'),
                  content: SizedBox(
                    height: 200,
                    child: SingleChildScrollView(child: Text(json)),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('إغلاق'),
                    ),
                  ],
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.download, color: kGreen),
            title: const Text('استيراد نسخة احتياطية'),
            subtitle: const Text('الصق JSON من نسخة سابقة'),
            onTap: () => _showImportDialog(context, backup),
          ),
        ],
      ),
    );
  }

  void _showImportDialog(BuildContext context, BackupService backup) {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('استيراد'),
        content: TextField(
          controller: controller,
          maxLines: 8,
          decoration: const InputDecoration(hintText: 'JSON...'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () async {
              try {
                await backup.importJson(controller.text);
                if (ctx.mounted) Navigator.pop(ctx);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تم الاستيراد — أعد تشغيل التطبيق'),
                    ),
                  );
                }
              } catch (e) {
                if (ctx.mounted) {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    SnackBar(content: Text('خطأ: $e')),
                  );
                }
              }
            },
            child: const Text('استيراد'),
          ),
        ],
      ),
    );
  }
}
