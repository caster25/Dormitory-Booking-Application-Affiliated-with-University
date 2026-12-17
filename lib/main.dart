import 'package:dorm_app/core/config/env.dart';
import 'package:dorm_app/core/router/app_router.dart';
import 'package:dorm_app/core/security/app_check.dart';
import 'package:dorm_app/core/theme/theme_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_key_store.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: Env.firebaseOptions);

  await activateAppCheck();

  FirebaseAuth.instance.authStateChanges().listen((user) {
    if (user != null) ChatKeyStore.instance.warmUp(user.uid);
  });

  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeProvider>().themeMode;
    return MaterialApp.router(
      routerConfig: appRouter,
      themeMode: themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blueGrey,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
