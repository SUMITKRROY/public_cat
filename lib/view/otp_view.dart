import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../components/otp_fields.dart';
import '../components/primary_button.dart';
import '../config/app_router.dart';
import '../modal/viewmodels/auth_viewmodel.dart';


class OtpView extends StatelessWidget {
  final String phone;
  const OtpView({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AuthViewModel>();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Verify OTP')),
      body: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Verify number', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('Code sent to +$phone', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            const SizedBox(height: 24),
            OtpFields(
              length: 6,
              onCompleted: vm.setOtp,
              errorText: vm.otpError,
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: vm.verifying ? 'Verifying...' : 'Confirm',
              loading: vm.verifying,
              onPressed: () async {
                final user = await vm.confirmOtp();
                if (user != null && context.mounted) {
                  Navigator.pushNamedAndRemoveUntil(context, AppRouter.chat, (_) => false);
                } else if (vm.otpError != null && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(vm.otpError!)));
                }
              },
            ),
            const SizedBox(height: 12),
            Text('Hint for demo: OTP is 123456', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
