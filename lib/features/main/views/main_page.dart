import "dart:async";

import "package:material_ui/material_ui.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:tracking/cubit/action_delete/action_delete_cubit.dart";
import "package:tracking/cubit/page_cubit.dart";
import "package:tracking/cubit/user/user_cubit.dart";
import "package:tracking/pages/auth/cubit/auth_cubit.dart";
import "package:tracking/pages/cards/wallet_page.dart";
import "package:tracking/pages/dashboard/cubit/transaction_cubit.dart";
import "package:tracking/pages/dashboard/cubit/wallet_cubit.dart";
import "package:tracking/pages/dashboard/home_page.dart";
import "package:tracking/pages/setting/profile_page.dart";
import "package:tracking/pages/statistic/activity_page.dart";
import "package:tracking/pages/statistic/cubit/chart_categories_cubit.dart";
import "package:tracking/theme.dart";
import "package:tracking/widgets/custom_buttom_navbar.dart";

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

    context.read<UserCubit>().fetchInitiate();
    context.read<AuthCubit>().checkToken(context);
    context.read<WalletCubit>().fetchUserWallet();
    context.read<TransactionCubit>().fetchInitiate();

    // Listen transaction success to refresh data
    final transactionCubit = context.read<TransactionCubit>();
    _transactionSubscription = transactionCubit.stream.listen((state) {
      if (state is TransactionActionSuccess) {
        transactionCubit.fetchInitiate();
      }
    });

    // Listen ActionDeleteCubit to start timer when isActive true
    _actionDeleteSubscription = context.read<ActionDeleteCubit>().stream.listen(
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

        final transactionCubit = context.read<TransactionCubit>();
        final walletCubit = context.read<WalletCubit>();
        final chartCategoriesCubit = context.read<ChartCategoriesCubit>();

        // Tunggu proses hapus selesai dulu baru refresh data,
        // agar data yang dihapus tidak muncul kembali.
        await context.read<ActionDeleteCubit>().deleteData();
        if (!mounted) return;

        transactionCubit.fetchInitiate();
        walletCubit.fetchUserWallet();
        chartCategoriesCubit.fetchInitate("1Y");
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
    final isActive = context.watch<ActionDeleteCubit>().state.isActive;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: kBaseColors,
      body: Stack(
        children: [
          SizedBox(
            height:
                MediaQuery.sizeOf(context).height - _navbarHeight - bottomInset,
            width: double.infinity,
            child: switch (context.watch<PageCubit>().state) {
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
    );
  }

  Widget _buildNotificationTimer(double bottomInset) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: GestureDetector(
        onTap: () {
          context.read<ActionDeleteCubit>().deactivate();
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
