import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoPageTransitionsBuilder;
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tracking/cubit/action_delete/action_delete_cubit.dart';
import 'package:tracking/cubit/page_cubit.dart';
import 'package:tracking/cubit/reffparam/reffparam_cubit.dart';
import 'package:tracking/cubit/user/user_cubit.dart';
import 'package:tracking/firebase_options.dart';
import 'package:tracking/pages/auth/cubit/auth_cubit.dart';
import 'package:tracking/pages/auth/sign_in_page.dart';
import 'package:tracking/pages/auth/sign_up_page.dart';
import 'package:tracking/pages/dashboard/cubit/transaction_cubit.dart';
import 'package:tracking/pages/dashboard/cubit/wallet_cubit.dart';
import 'package:tracking/pages/main_page.dart';
import 'package:tracking/pages/splash_page.dart';
import 'package:tracking/pages/statistic/cubit/chart_categories_cubit.dart';
import 'package:tracking/pages/success_page.dart';
import 'package:tracking/theme.dart';

Future<void> main() async {
  // Binding harus diinisialisasi sebelum mengakses asset bundle / plugin.
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Aplikasi didesain untuk mode portrait di Android & iOS.
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => PageCubit()),
        BlocProvider(create: (context) => UserCubit()),
        BlocProvider(create: (context) => WalletCubit()),
        BlocProvider(create: (context) => ReffparamCubit()),
        BlocProvider(create: (context) => TransactionCubit()),
        BlocProvider(create: (context) => ActionDeleteCubit()),
        BlocProvider(create: (context) => ChartCategoriesCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Cashy Tracking',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryV2Color),
          scaffoldBackgroundColor: kBaseColors,
          // Transisi halaman native: geser ala Cupertino di iOS,
          // zoom/predictive back di Android.
          pageTransitionsTheme: const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
              TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            },
          ),
        ),
        builder: (context, child) {
          // Batasi skala font sistem agar layout tidak pecah di layar kecil,
          // namun tetap menghormati pengaturan aksesibilitas pengguna.
          final mediaQuery = MediaQuery.of(context);
          return MediaQuery(
            data: mediaQuery.copyWith(
              textScaler: mediaQuery.textScaler.clamp(
                minScaleFactor: 0.85,
                maxScaleFactor: 1.2,
              ),
            ),
            child: child ?? const SizedBox.shrink(),
          );
        },
        routes: {
          "/": (context) => const SplashPage(),
          "/main": (context) => const MainPage(),
          "/sign-up": (context) => const SignUpPage(),
          "/sign-in": (context) => const SignInPage(),
          "/success-page": (context) => const SuccessPage(),
        },
      ),
    );
  }
}
