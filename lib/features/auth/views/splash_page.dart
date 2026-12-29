import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tracking/features/auth/view_models/auth_view_model.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), _redirect);
  }

  Future<void> _redirect() async {
    final hasSession = await context.read<AuthViewModel>().hasSession();
    if (!mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      hasSession ? '/main' : '/sign-in',
      (route) => false,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 150,
          height: 150,
          decoration: const BoxDecoration(
            image: DecorationImage(image: AssetImage("assets/img_logo.png")),
          ),
        ),
      ),
    );
  }
}
