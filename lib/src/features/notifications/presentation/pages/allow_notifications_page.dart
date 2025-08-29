import 'package:flutter/material.dart';
import '../../../../core/router/app_router.dart';
import '../../../common/widgets/app_button.dart';

class AllowNotificationsPage extends StatelessWidget {
  const AllowNotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Turn on notifications to get the most out of MindMe', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text('Get gentle check-ins, daily reminders, and get mindful nudges when you need them.'),
            const Spacer(),
            AppButton(label: 'Allow notifications', onPressed: () => Navigator.pushNamed(context, AppRouter.success)),
            const SizedBox(height: 12),
            AppButton(label: 'Maybe later', onPressed: () => Navigator.pushNamed(context, AppRouter.success)),
          ],
        ),
      ),
    );
  }
}
