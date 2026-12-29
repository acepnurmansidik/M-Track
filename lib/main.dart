import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:tracking/app/app.dart';
import 'package:tracking/firebase_options.dart';

Future<void> main() async {
  // Binding harus diinisialisasi sebelum mengakses asset bundle / plugin.
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Aplikasi didesain untuk mode portrait di Android & iOS.
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const MyApp());
}
