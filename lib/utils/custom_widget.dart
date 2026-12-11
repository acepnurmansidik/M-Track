import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';

/// Route navigasi yang menyesuaikan platform:
/// - iOS: [CupertinoPageRoute] agar gesture swipe-back bawaan iOS berfungsi.
/// - Android & lainnya: animasi geser dari kanan.
Route<T> createRoute<T>(Widget targetPage) {
  if (defaultTargetPlatform == TargetPlatform.iOS) {
    return CupertinoPageRoute<T>(builder: (context) => targetPage);
  }

  return PageRouteBuilder<T>(
    pageBuilder: (context, animation, secondaryAnimation) => targetPage,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0); // Mulai dari kanan
      const end = Offset.zero; // Berhenti di posisi normal
      const curve = Curves.easeInOut;

      final tween = Tween(
        begin: begin,
        end: end,
      ).chain(CurveTween(curve: curve));

      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}
