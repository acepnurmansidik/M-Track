import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tracking/core/theme/app_theme.dart';
import 'package:tracking/core/utils/formatters.dart';
import 'package:tracking/features/transaction/view_models/transaction_view_model.dart';
import 'package:tracking/features/transaction/widgets/transaction_item.dart';
import 'package:tracking/features/wallet/view_models/wallet_view_model.dart';

class WalletBalanceDetails extends StatefulWidget {
  const WalletBalanceDetails({super.key});

  @override
  State<WalletBalanceDetails> createState() => _WalletBalanceDetailsState();
}

class _WalletBalanceDetailsState extends State<WalletBalanceDetails> {
  int selectedIndex = 0;
  int totalExpense = 0;
  int totalIncome = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          ListView(children: [_balanceInfoSection()]),
          _detailMonthlyTransaction(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      surfaceTintColor: kPrimaryV2Color,
      backgroundColor: kPrimaryV2Color,
      title: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.maybePop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.adaptive.arrow_back, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _balanceInfoSection() {
    Widget itemNavigation({EdgeInsets margin = EdgeInsets.zero}) {
      return Container(
        height: 55,
        width: 55,
        margin: margin,
        decoration: BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.circular(14),
        ),
      );
    }

    return Container(
      alignment: Alignment.topCenter,
      height: 400,
      decoration: BoxDecoration(color: kPrimaryV2Color),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            height: 275,
            decoration: BoxDecoration(
              image: DecorationImage(
                colorFilter: ColorFilter.mode(
                  kWhiteColor.withValues(alpha: .2),
                  BlendMode.srcIn,
                ),
                image: const AssetImage('assets/wave1.png'),
              ),
            ),
          ),
          BlocBuilder<WalletViewModel, WalletState>(
            builder: (context, state) {
              if (state is WalletLoading) {
              } else if (state is WalletSuccess) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      formatCurrency(state.walletSelected.amount),
                      style: whiteTextStyle.copyWith(
                        fontSize: 32,
                        fontWeight: bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      state.walletSelected.vaNumber,
                      style: whiteTextStyle.copyWith(
                        fontSize: 16,
                        fontWeight: light,
                      ),
                    ),
                  ],
                );
              }
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    formatCurrency(634762342),
                    style: whiteTextStyle.copyWith(
                      fontSize: 32,
                      fontWeight: bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    formatCurrency(634762342),
                    style: whiteTextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: light,
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              );
            },
          ),
          Container(
            margin: const EdgeInsets.only(top: 120),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                itemNavigation(margin: const EdgeInsets.only(left: 0)),
                itemNavigation(margin: const EdgeInsets.only(left: 20)),
                itemNavigation(margin: const EdgeInsets.only(left: 20)),
                itemNavigation(margin: const EdgeInsets.only(left: 20)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailMonthlyTransaction() {
    return SizedBox.expand(
      child: DraggableScrollableSheet(
        initialChildSize: 0.65,
        minChildSize: 0.65,
        maxChildSize: 1,
        builder: (context, scrollController) {
          return BlocBuilder<TransactionViewModel, TransactionState>(
            builder: (context, state) {
              if (state is TransactionLoading) {
                return Container(
                  padding: EdgeInsets.only(top: defaultMargin),
                  decoration: BoxDecoration(color: kWhiteColor),
                  child: Center(
                    child: CircularProgressIndicator.adaptive(
                      valueColor: AlwaysStoppedAnimation(kPrimaryV2Color),
                    ),
                  ),
                );
              } else if (state is TransactionSuccess &&
                  state.transactionPeriode.data.isNotEmpty) {
                // Jaga index tetap valid ketika jumlah periode berubah
                // setelah refresh data (mencegah RangeError).
                final selected = selectedIndex.clamp(
                  0,
                  state.transactionPeriode.data.length - 1,
                );
                final reversedData = state.transactionPeriode.data.reversed
                    .toList();
                return Container(
                  padding: EdgeInsets.only(top: defaultMargin),
                  decoration: BoxDecoration(color: kWhiteColor),
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      // Daftar transaksi menggunakan ListView dengan scrollController
                      Container(
                        margin: const EdgeInsets.only(
                          top: 75,
                          left: 15,
                          right: 15,
                        ),
                        child: ListView.builder(
                          controller: scrollController,
                          itemCount: state
                              .transactionPeriode
                              .data[selected]
                              .listData
                              .length,
                          itemBuilder: (context, index) {
                            final everyItem = state
                                .transactionPeriode
                                .data[selected]
                                .listData[index];

                            return TransactionItem(
                              sId: everyItem.sId,
                              nominal: everyItem.totalAmount,
                              transactionCode: everyItem.transactionCode,
                              datetime: everyItem.date,
                              title: everyItem.categoryName,
                              isIncome: everyItem.typeName,
                              notes: everyItem.note,
                              color: Colors.grey[100]!,
                              isActiveDismissible: false,
                            );
                          },
                        ),
                      ),
                      // Header dan drag handle
                      Column(
                        children: [
                          Container(
                            height: 5,
                            width: 50,
                            margin: const EdgeInsets.only(bottom: 15),
                            decoration: BoxDecoration(
                              color: kDoveGreyColor,
                              borderRadius: const BorderRadius.all(
                                Radius.circular(18),
                              ),
                            ),
                          ),
                          Container(
                            alignment: Alignment.centerRight,
                            width: MediaQuery.sizeOf(context).width,
                            child: SingleChildScrollView(
                              reverse: true,
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: reversedData.asMap().entries.map((
                                  entry,
                                ) {
                                  final idx = entry.key;
                                  final periode = entry.value.periode;
                                  // Karena data dibalik, indeks asli = originalLength - 1 - idx
                                  final originalIndex =
                                      state.transactionPeriode.data.length -
                                      1 -
                                      idx;
                                  final isSelected = selected == originalIndex;

                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedIndex = originalIndex;
                                      });
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 15,
                                        vertical: 15,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                            color: isSelected
                                                ? kPrimaryV2Color
                                                : kWhiteColor,
                                            width: 2,
                                          ),
                                        ),
                                      ),
                                      child: Text(
                                        periode,
                                        style: blackTextStyle.copyWith(
                                          fontWeight: isSelected
                                              ? semibold
                                              : light,
                                          color: isSelected
                                              ? kPrimaryV2Color
                                              : kGreyColor,
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }
              // Default fallback UI jika state lain
              return Container(
                padding: EdgeInsets.only(top: defaultMargin),
                decoration: BoxDecoration(color: kWhiteColor),
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 50),
                      child: ListView(
                        controller: scrollController,
                        children: const [],
                      ),
                    ),
                    Column(
                      children: [
                        Container(
                          height: 5,
                          width: 50,
                          margin: const EdgeInsets.only(bottom: 15),
                          decoration: BoxDecoration(
                            color: kDoveGreyColor,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(18),
                            ),
                          ),
                        ),
                        Container(
                          alignment: Alignment.centerRight,
                          width: MediaQuery.of(context).size.width,
                          child: SingleChildScrollView(
                            reverse: true,
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: defaultMargin,
                                    vertical: 15,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: kPrimaryV2Color,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    'July 2025',
                                    style: blackTextStyle.copyWith(
                                      fontWeight: semibold,
                                      color: kPrimaryV2Color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
