import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:tracking/services/auth_service.dart';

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
    String? token;
    try {
      token = await AuthService.storage.read(key: AuthService.tokenKey);
    } catch (_) {
      // Data keystore/keychain korup (mis. setelah restore backup),
      // anggap belum login daripada aplikasi tertahan di splash.
      token = null;
    }

    if (!mounted) return;

    final hasToken = token != null && token.isNotEmpty;
    Navigator.pushNamedAndRemoveUntil(
      context,
      hasToken ? '/main' : '/sign-in',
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
