import 'package:flutter/material.dart';
import '../../../../core/router/app_router.dart';
import '../../../common/widgets/app_button.dart';

class LegalPage extends StatelessWidget {
  const LegalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign up')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your data is yours', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text('Lorem ipsum dolor sit amet…'),
            const SizedBox(height: 16),
            Text('This app isn\'t the same as therapy', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text('Disclaimer: Lorem ipsum dolor sit amet…'),
            const Spacer(),
            AppButton(label: 'I Accept', onPressed: () => Navigator.pushNamed(context, AppRouter.signUp)),
          ],
        ),
      ),
    );
  }
}
