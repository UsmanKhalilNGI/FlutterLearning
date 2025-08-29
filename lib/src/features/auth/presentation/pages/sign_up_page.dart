import 'package:flutter/material.dart';
import '../../../../core/router/app_router.dart';
import '../../../common/widgets/app_button.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final email = TextEditingController();
  final phone = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create an account')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Company email')),
            const SizedBox(height: 12),
            TextField(controller: phone, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Mobile number')),
            const Spacer(),
            AppButton(
              label: 'Continue',
              onPressed: () => Navigator.pushNamed(context, AppRouter.otp, arguments: {'next': AppRouter.name}),
            ),
          ],
        ),
      ),
    );
  }
}
