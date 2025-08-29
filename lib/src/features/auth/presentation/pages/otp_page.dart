import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/cubit/auth_cubit.dart';
import '../../../../core/router/app_router.dart';
import '../../../common/widgets/app_button.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final nodes = List.generate(6, (_) => FocusNode());
  final ctrls = List.generate(6, (_) => TextEditingController());

  @override
  void initState() {
    super.initState();
    context.read<AuthCubit>().startOtpTimer();
  }

  @override
  Widget build(BuildContext context) {
    final String nextRoute = (ModalRoute.of(context)?.settings.arguments as Map?)?['next'] ?? AppRouter.success;

    return Scaffold(
      appBar: AppBar(title: const Text('Enter code')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            const Text('A code was sent via SMS.'),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (i) {
                return Container(
                  width: 44, margin: const EdgeInsets.symmetric(horizontal: 6),
                  child: TextField(
                    controller: ctrls[i],
                    focusNode: nodes[i],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    decoration: const InputDecoration(counterText: ''),
                    onChanged: (v) {
                      if (v.isNotEmpty && i < 5) FocusScope.of(context).requestFocus(nodes[i+1]);
                    },
                  ),
                );
              }),
            ),
            const SizedBox(height: 12),
            BlocBuilder<AuthCubit, int>(
              builder: (_, sec) {
                return Text(sec > 0 ? 'Resend in ${sec}s' : 'You can resend now');
              },
            ),
            const Spacer(),
            AppButton(
              label: 'Continue',
              onPressed: () => Navigator.pushNamed(context, nextRoute),
            ),
          ],
        ),
      ),
    );
  }
}
