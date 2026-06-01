import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'auth/auth_service.dart';
import 'auth/auth_screen.dart';

class MedicalConsultationApp extends StatelessWidget {
  const MedicalConsultationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AuthService>(
      create: (_) => AuthService(),
      child: MaterialApp(
        title: 'Medical Consultation App',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const AuthScreen(),
      ),
    );
  }
}
