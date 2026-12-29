import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoPageTransitionsBuilder;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tracking/core/theme/app_theme.dart';
import 'package:tracking/features/auth/view_models/auth_view_model.dart';
import 'package:tracking/features/auth/views/sign_in_page.dart';
import 'package:tracking/features/auth/views/sign_up_page.dart';
import 'package:tracking/features/auth/views/splash_page.dart';
import 'package:tracking/features/main/view_models/page_view_model.dart';
import 'package:tracking/features/main/views/main_page.dart';
import 'package:tracking/features/profile/view_models/user_view_model.dart';
import 'package:tracking/features/statistic/view_models/chart_categories_view_model.dart';
import 'package:tracking/features/transaction/view_models/action_delete_view_model.dart';
import 'package:tracking/features/transaction/view_models/reffparam_view_model.dart';
import 'package:tracking/features/transaction/view_models/transaction_view_model.dart';
import 'package:tracking/features/transaction/views/success_page.dart';
import 'package:tracking/features/wallet/view_models/wallet_view_model.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthViewModel()),
        BlocProvider(create: (context) => PageViewModel()),
        BlocProvider(create: (context) => UserViewModel()),
        BlocProvider(create: (context) => WalletViewModel()),
        BlocProvider(create: (context) => ReffparamViewModel()),
        BlocProvider(create: (context) => TransactionViewModel()),
        BlocProvider(create: (context) => ActionDeleteViewModel()),
        BlocProvider(create: (context) => ChartCategoriesViewModel()),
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
