import 'package:flutter/material.dart';
import '../../../../core/router/app_router.dart';
import '../../../common/widgets/app_button.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final phone = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: phone, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Mobile number')),
            const Spacer(),
            AppButton(
              label: 'Continue',
              onPressed: () => Navigator.pushNamed(context, AppRouter.otp, arguments: {'next': AppRouter.success}),
            ),
          ],
        ),
      ),
    );
  }
}
