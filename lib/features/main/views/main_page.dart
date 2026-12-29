import "dart:async";

import "package:material_ui/material_ui.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:tracking/core/theme/app_theme.dart";
import "package:tracking/features/auth/view_models/auth_view_model.dart";
import "package:tracking/features/dashboard/views/home_page.dart";
import "package:tracking/features/main/view_models/page_view_model.dart";
import "package:tracking/features/main/widgets/custom_buttom_navbar.dart";
import "package:tracking/features/profile/view_models/user_view_model.dart";
import "package:tracking/features/profile/views/profile_page.dart";
import "package:tracking/features/statistic/view_models/chart_categories_view_model.dart";
import "package:tracking/features/statistic/views/activity_page.dart";
import "package:tracking/features/transaction/view_models/action_delete_view_model.dart";
import "package:tracking/features/transaction/view_models/transaction_view_model.dart";
import "package:tracking/features/wallet/view_models/wallet_view_model.dart";
import "package:tracking/features/wallet/views/wallet_page.dart";

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  static const double _navbarHeight = 53;

  int _timeCount = 5;
  Timer? _timer;
  String idTrx = "";

  // Subscription harus di-cancel saat dispose agar tidak terjadi memory leak
  // dan pemanggilan context setelah widget tidak lagi aktif (crash).
  StreamSubscription<TransactionState>? _transactionSubscription;
  StreamSubscription<ActionDeleteState>? _actionDeleteSubscription;

  @override
  void initState() {
    super.initState();

    context.read<UserViewModel>().fetchInitiate();
    context.read<AuthViewModel>().checkToken();
    context.read<WalletViewModel>().fetchUserWallet();
    context.read<TransactionViewModel>().fetchInitiate();

    // Listen transaction success to refresh data
    final transactionViewModel = context.read<TransactionViewModel>();
    _transactionSubscription = transactionViewModel.stream.listen((state) {
      if (state is TransactionActionSuccess) {
        transactionViewModel.fetchInitiate();
      }
    });

    // Listen ActionDeleteViewModel to start timer when isActive true
    _actionDeleteSubscription = context.read<ActionDeleteViewModel>().stream.listen(
      (state) {
        if (!mounted) return;
        if (state.isActive) {
          _startNotificationTimer();
        } else if (state is ActionDeleteFailed) {
          _cancelNotification();
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.error)));
        } else {
          _cancelNotification();
        }
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _transactionSubscription?.cancel();
    _actionDeleteSubscription?.cancel();
    super.dispose();
  }

  void _startNotificationTimer() {
    // Jika timer sudah aktif, jangan buat timer baru
    if (_timer != null && _timer!.isActive) return;

    setState(() {
      _timeCount = 5;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (_timeCount == 0) {
        timer.cancel();
        if (!mounted) return;
        setState(() {
          _timeCount = 5;
        });

        final transactionViewModel = context.read<TransactionViewModel>();
        final walletViewModel = context.read<WalletViewModel>();
        final chartCategoriesViewModel = context.read<ChartCategoriesViewModel>();

        // Tunggu proses hapus selesai dulu baru refresh data,
        // agar data yang dihapus tidak muncul kembali.
        await context.read<ActionDeleteViewModel>().deleteData();
        if (!mounted) return;

        transactionViewModel.fetchInitiate();
        walletViewModel.fetchUserWallet();
        chartCategoriesViewModel.fetchInitate("1Y");
      } else {
        if (!mounted) return;
        setState(() {
          _timeCount -= 1;
        });
      }
    });
  }

  void _cancelNotification() {
    _timer?.cancel();
    _timer = null;
    if (!mounted) return;
    setState(() {
      _timeCount = 5;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isActive = context.watch<ActionDeleteViewModel>().state.isActive;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return BlocListener<AuthViewModel, AuthState>(
      // Berlaku untuk logout dari profil maupun sesi yang tidak ditemukan.
      listenWhen: (previous, current) => current is AuthSignOutToken,
      listener: (context, state) => Navigator.pushNamedAndRemoveUntil(
        context,
        '/sign-in',
        (route) => false,
      ),
      child: Scaffold(
        backgroundColor: kBaseColors,
        body: Stack(
          children: [
            SizedBox(
              height:
                  MediaQuery.sizeOf(context).height -
                  _navbarHeight -
                  bottomInset,
              width: double.infinity,
              child: switch (context.watch<PageViewModel>().state) {
                0 => const HomePage(),
                1 => const WalletPage(),
                2 => const ActivityPage(),
                _ => const ProfilePage(),
              },
            ),
            const Align(
              alignment: Alignment.bottomCenter,
              child: CustomButtomNavbar(),
            ),
            if (isActive) _buildNotificationTimer(bottomInset),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationTimer(double bottomInset) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: GestureDetector(
        onTap: () {
          context.read<ActionDeleteViewModel>().deactivate();
          _cancelNotification();
        },
        child: Container(
          height: 45,
          width: MediaQuery.sizeOf(context).width / 1.12,
          margin: EdgeInsets.only(bottom: 90 + bottomInset),
          padding: EdgeInsets.symmetric(horizontal: defaultMargin),
          decoration: BoxDecoration(
            color: kBackgroundNotifColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SizedBox(
                    height: 26,
                    width: 26,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(
                          backgroundColor: kWhiteColor,
                          strokeWidth: 2.5,
                          value: _timeCount / 5,
                        ),
                        Text(
                          '$_timeCount',
                          style: whiteTextStyle.copyWith(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15),
                  Text(
                    "click for cancel",
                    style: whiteTextStyle.copyWith(fontSize: 14),
                  ),
                ],
              ),
              Text("Undo", style: darkBlueTextStyle.copyWith(fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }
}
