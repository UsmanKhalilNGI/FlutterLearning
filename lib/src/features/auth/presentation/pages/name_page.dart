import 'package:flutter/material.dart';
import '../../../../core/router/app_router.dart';
import '../../../common/widgets/app_button.dart';

class NamePage extends StatefulWidget {
  const NamePage({super.key});

  @override
  State<NamePage> createState() => _NamePageState();
}

class _NamePageState extends State<NamePage> {
  final name = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("What's your name?")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: 'e.g. Ali'), textCapitalization: TextCapitalization.words),
            const Spacer(),
            AppButton(
              label: 'Continue',
              onPressed: () => Navigator.pushNamed(context, AppRouter.allowNotifications),
            ),
          ],
        ),
      ),
    );
  }
}
