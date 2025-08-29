import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../config/app_router.dart';
import '../modal/viewmodels/splash_viewmodel.dart';


class SplashView extends StatefulWidget {
  const SplashView({super.key});
  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final vm = context.read<SplashViewModel>();
      await vm.init();
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, vm.loggedIn ? AppRouter.chat : AppRouter.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: cs.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.message_rounded, size: 56, color: cs.onPrimaryContainer),
            ),
            const SizedBox(height: 16),
            Text('Chat Demo', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
