import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../components/phone_text_field.dart';
import '../components/primary_button.dart';
import '../config/app_router.dart';
import '../modal/viewmodels/auth_viewmodel.dart';


class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AuthViewModel>();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Welcome 👋', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('Enter your phone number to continue', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            const SizedBox(height: 24),
            PhoneTextField(
              hint: 'Phone number',
              onChanged: vm.setPhone,
              errorText: vm.phoneError,
              initialValue: vm.phone,
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: vm.sendingOtp ? 'Sending...' : 'Send OTP',
              loading: vm.sendingOtp,
              onPressed: () async {
                final ok = await vm.sendOtp();
                if (ok && context.mounted) {
                  Navigator.pushNamed(context, AppRouter.otp, arguments: {'phone': vm.phone});
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
