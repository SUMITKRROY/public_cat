import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:public_cat/service/di/locator.dart';

import 'config/app_router.dart';
import 'config/app_theme.dart';

import 'modal/viewmodels/auth_viewmodel.dart';
import 'modal/viewmodels/chat_viewmodel.dart';
import 'modal/viewmodels/splash_viewmodel.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SplashViewModel()),
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => ChatViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Chat Demo',
        theme: buildAppTheme(),
        initialRoute: AppRouter.splash,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
