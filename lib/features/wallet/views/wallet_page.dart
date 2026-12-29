import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:tracking/core/theme/app_theme.dart';
import 'package:tracking/core/utils/formatters.dart';
import 'package:tracking/core/utils/page_route.dart';
import 'package:tracking/features/notification/widgets/notification_navigation_item.dart';
import 'package:tracking/features/profile/view_models/user_view_model.dart';
import 'package:tracking/features/transaction/view_models/transaction_view_model.dart';
import 'package:tracking/features/transaction/widgets/transaction_item.dart';
import 'package:tracking/features/wallet/view_models/wallet_view_model.dart';
import 'package:tracking/features/wallet/views/wallet_balance_details.dart';
import 'package:tracking/features/wallet/widgets/wallet_item.dart';
import 'package:tracking/features/wallet/widgets/wallet_style.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TypeDataChart {
  TypeDataChart(this.periode, this.totalExpense, this.totalIncome);

  final String periode;
  final int totalIncome;
  final int totalExpense;
}

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  void _onHorizontalDragUpdate(DragUpdateDetails details) {
    if (details.delta.dx > 0) {
      // Swipe ke kanan
      setState(() {});
    } else if (details.delta.dx < 0) {
      // Swipe ke kiri
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    // Hormati status bar / notch / Dynamic Island di iOS & Android.
    final topPadding = math.max(50.0, MediaQuery.paddingOf(context).top + 10);

    return ListView(
      padding: EdgeInsets.only(top: topPadding, bottom: 30),
      children: [
        _titleSection(),
        _cardSection(),
        _listButtonSection(),
        _typeChartSection(),
        _typeSection(),
        _categoryListSection(),
      ],
    );
  }

  Widget _titleSection() {
    return Container(
      margin: EdgeInsets.only(
        bottom: 15,
        left: defaultMargin,
        right: defaultMargin,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<UserViewModel, UserState>(
                  builder: (context, state) {
                    if (state is UserLoading) {
                    } else if (state is UserSuccess) {
                      return Text.rich(
                        TextSpan(
                          children: [
                            const TextSpan(text: "Hi, "),
                            TextSpan(
                              text: toTitleCase(
                                state.userProfile.data.name.split(' ')[0],
                              ),
                            ),
                          ],
                          style: blackTextStyle.copyWith(
                            fontWeight: semibold,
                            fontSize: 16,
                          ),
                        ),
                      );
                    }
                    return Text.rich(
                      TextSpan(
                        children: [
                          const TextSpan(text: "Hi, "),
                          TextSpan(text: toTitleCase("john doe")),
                        ],
                        style: blackTextStyle.copyWith(
                          fontWeight: semibold,
                          fontSize: 16,
                        ),
                      ),
                    );
                  },
                ),
                Text(
                  'How are you today',
                  style: greyTextStyle.copyWith(
                    color: kGreyColor.withValues(alpha: .9),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            margin: const EdgeInsets.only(right: 5),
            decoration: BoxDecoration(
              color: kGreenColor.withValues(alpha: .05),
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: kGreenColor.withValues(alpha: .3)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.card_giftcard_rounded, size: 20, color: kGreenColor),
                const SizedBox(width: 5),
                Text("Reward", style: greenTextStyle),
              ],
            ),
          ),
          NotificationNavigationItem(isShowNotif: false),
        ],
      ),
    );
  }

  Widget _cardSection() {
    return Container(
      margin: EdgeInsets.only(
        bottom: 20,
        left: defaultMargin,
        right: defaultMargin,
      ),
      height: 200,
      child: Stack(
        children: [
          BlocBuilder<WalletViewModel, WalletState>(
            builder: (context, state) {
              if (state is WalletLoading) {
              } else if (state is WalletSuccess) {
                return WalletItem(
                  nominal: state.walletSelected.amount,
                  vaNumber: state.walletSelected.vaNumber,
                  number: state.walletSelected.number,
                  exp: state.walletSelected.exp,
                  styleCard: WalletThemeData.typeFromName(
                    state.walletSelected.styleCard,
                  ),
                  currency: (state.walletSelected.currencyId.value ?? '-')
                      .toUpperCase(),
                );
              }
              return const WalletItem();
            },
          ),
          GestureDetector(
            onHorizontalDragUpdate: _onHorizontalDragUpdate,
            child: Align(
              alignment: Alignment.bottomRight,
              child: Container(
                height: 45,
                width: 130,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: kBlackColor,
                ),
                child: Text(
                  "Add Money",
                  style: whiteTextStyle.copyWith(fontSize: 14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _listButtonSection() {
    Widget itemButton(
      Function onNavigation, {
      String title = "",
      double padding = 13,
    }) {
      return GestureDetector(
        onTap: () => onNavigation(),
        child: Container(
          height: 50,
          width: 50,
          padding: EdgeInsets.all(padding),
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: kGreyColor.withValues(alpha: .15),
          ),
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage('assets/$title.png')),
            ),
          ),
        ),
      );
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: defaultMargin),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          itemButton(() {
            Navigator.push(context, createRoute(const WalletBalanceDetails()));
          }, title: "card"),
          itemButton(title: "send", () {}),
          itemButton(title: "remind", padding: 12, () {}),
          itemButton(title: "menu", () {}),
          itemButton(title: "menu", () {}),
        ],
      ),
    );
  }

  Widget _typeSection() {
    Widget buildCashflowItem(bool isIncome, String title, int amount) {
      return SizedBox(
        width: MediaQuery.of(context).size.width / 2.23,
        height: 60,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 40,
              width: 40,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isIncome ? Colors.green[50] : Colors.red[50],
              ),
              child: Transform.rotate(
                angle: isIncome ? 1.6 : -1.6,
                child: Icon(
                  Icons.arrow_back,
                  size: 20,
                  color: isIncome ? Colors.green[500] : Colors.red[500],
                ),
              ),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width / 3.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TweenAnimationBuilder<int>(
                    tween: IntTween(
                      begin: amount == 0 ? 0 : amount ~/ 2,
                      end: amount,
                    ),
                    duration: const Duration(milliseconds: 1100),
                    builder: (context, value, child) {
                      return Text(
                        formatRupiah(value),
                        style: greenTextStyle.copyWith(
                          color: isIncome ? Colors.green[300] : Colors.red[300],
                        ),
                        overflow: TextOverflow.ellipsis,
                      );
                    },
                  ),
                  Text(title, style: greyTextStyle),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: defaultMargin),
      child: BlocBuilder<TransactionViewModel, TransactionState>(
        builder: (context, state) {
          if (state is TransactionLoading) {
          } else if (state is TransactionSuccess) {
            int totalIncome = 0;
            int totalExpense = 0;
            for (var item in state.transactionPeriode.data) {
              totalIncome += item.income;
              totalExpense += item.expense;
            }
            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              height: 60,
              child: Row(
                children: [
                  buildCashflowItem(true, "Income", totalIncome),
                  Container(height: 50, width: .3, color: kGreyColor),
                  buildCashflowItem(false, "Expense", totalExpense),
                ],
              ),
            );
          }
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            height: 60,
            child: Row(
              children: [
                buildCashflowItem(true, "Income", 0),
                Container(height: 50, width: .3, color: kGreyColor),
                buildCashflowItem(false, "Expense", 0),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _typeChartSection() {
    List<TypeDataChart> dChart = [
      TypeDataChart('Jan 2025', 35, 40),
      TypeDataChart('Feb 2025', 60, 36),
      TypeDataChart('Mar 2025', 98, 34),
      TypeDataChart('Apr 2025', 34, 75),
      TypeDataChart('Mei 2025', 56, 42),
      TypeDataChart('Jun 2025', 77, 65),
      TypeDataChart('Jul 2025', 24, 67),
    ];
    return Container(
      margin: EdgeInsets.symmetric(horizontal: defaultMargin),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Container(
          height: 230,
          margin: const EdgeInsets.only(bottom: 20, top: 10),
          width: (dChart.length * 60) + 50,
          child: BlocBuilder<TransactionViewModel, TransactionState>(
            builder: (context, state) {
              if (state is TransactionLoading) {
              } else if (state is TransactionSuccess) {
                List<TypeDataChart> dChart = state.transactionPeriode.data.map((
                  everyItem,
                ) {
                  return TypeDataChart(
                    everyItem.periode,
                    everyItem.expense,
                    everyItem.income,
                  );
                }).toList();
                return SfCartesianChart(
                  tooltipBehavior: TooltipBehavior(enable: true),
                  onTooltipRender: (TooltipArgs args) {
                    // args.text biasanya: "Income : 12345"
                    if (args.text != null) {
                      final parts = args.text!.split(':');
                      if (parts.length == 2) {
                        final label = parts[0].trim();
                        final valueStr = parts[1].trim();
                        final value = double.tryParse(valueStr) ?? 0;
                        args.text = '$label : ${formatCurrency(value)}';
                      }
                    }
                  },
                  margin: const EdgeInsets.all(0),
                  enableMultiSelection: true,
                  plotAreaBorderWidth: 0,
                  primaryXAxis: const CategoryAxis(
                    majorGridLines: MajorGridLines(width: 1),
                    axisLine: AxisLine(width: 1),
                    majorTickLines: MajorTickLines(size: 1),
                  ),
                  primaryYAxis: NumericAxis(
                    axisLabelFormatter: (AxisLabelRenderDetails args) {
                      final label = formatCurrencyIDRNumberShort(args.value);
                      return ChartAxisLabel(label, null);
                    },
                    majorGridLines: const MajorGridLines(width: 1),
                    axisLine: const AxisLine(width: 1),
                    majorTickLines: const MajorTickLines(size: 1),
                  ),
                  series: [
                    SplineSeries<TypeDataChart, String>(
                      name: "Income",
                      color: kGreenColor,
                      markerSettings: const MarkerSettings(isVisible: true),
                      onRendererCreated: (controller) {},
                      onPointLongPress: (pointInteractionDetails) {},
                      dataSource: dChart,
                      xValueMapper: (TypeDataChart sales, _) => sales.periode,
                      yValueMapper: (TypeDataChart sales, _) =>
                          sales.totalIncome,
                      dataLabelSettings: DataLabelSettings(
                        isVisible: true,
                        // Custom formatter untuk label data
                        builder:
                            (data, point, series, pointIndex, seriesIndex) {
                              final value = data.totalIncome;
                              return Text(formatCurrency(value));
                            },
                      ),
                    ),
                    // LineSeries<TypeDataChart, String>(
                    //   name: "Income",
                    //   color: kGreenColor,
                    //   markerSettings: const MarkerSettings(isVisible: true),
                    //   onRendererCreated: (controller) {},
                    //   onPointLongPress: (pointInteractionDetails) {},
                    //   dataSource: dChart,
                    //   xValueMapper: (TypeDataChart sales, _) => sales.periode,
                    //   yValueMapper: (TypeDataChart sales, _) =>
                    //       sales.totalIncome,
                    //   dataLabelSettings: DataLabelSettings(
                    //     isVisible: true,
                    //     // Custom formatter untuk label data
                    //     builder:
                    //         (data, point, series, pointIndex, seriesIndex) {
                    //       final value = data.totalIncome;
                    //       return Text(formatCurrency(value));
                    //     },
                    //   ),
                    // ),
                    SplineSeries<TypeDataChart, String>(
                      name: "Expense",
                      color: kRedColor,
                      markerSettings: const MarkerSettings(isVisible: true),
                      onRendererCreated: (controller) {},
                      onPointLongPress: (pointInteractionDetails) {},
                      dataSource: dChart,
                      xValueMapper: (TypeDataChart sales, _) => sales.periode,
                      yValueMapper: (TypeDataChart sales, _) =>
                          sales.totalExpense,
                      dataLabelSettings: DataLabelSettings(
                        isVisible: true,
                        builder:
                            (data, point, series, pointIndex, seriesIndex) {
                              final value = data.totalExpense;
                              return Text(formatCurrency(value));
                            },
                      ),
                    ),
                    // LineSeries<TypeDataChart, String>(
                    //   name: "Expense",
                    //   color: kRedColor,
                    //   markerSettings: const MarkerSettings(isVisible: true),
                    //   onRendererCreated: (controller) {},
                    //   onPointLongPress: (pointInteractionDetails) {},
                    //   dataSource: dChart,
                    //   xValueMapper: (TypeDataChart sales, _) => sales.periode,
                    //   yValueMapper: (TypeDataChart sales, _) =>
                    //       sales.totalExpense,
                    //   dataLabelSettings: DataLabelSettings(
                    //     isVisible: true,
                    //     // Custom formatter untuk label data
                    //     builder:
                    //         (data, point, series, pointIndex, seriesIndex) {
                    //       final value = data.totalExpense;
                    //       return Text(formatCurrency(value));
                    //     },
                    //   ),
                    // ),
                  ],
                );
              }
              return SfCartesianChart(
                tooltipBehavior: TooltipBehavior(enable: true),
                margin: const EdgeInsets.all(0),
                enableMultiSelection: true,
                plotAreaBorderWidth: 0,
                primaryXAxis: const CategoryAxis(
                  majorGridLines: MajorGridLines(width: 1),
                  axisLine: AxisLine(width: 1),
                  majorTickLines: MajorTickLines(size: 1),
                ),
                primaryYAxis: const NumericAxis(
                  // isVisible: false,
                  majorGridLines: MajorGridLines(width: 1),
                  axisLine: AxisLine(width: 1),
                  majorTickLines: MajorTickLines(size: 1),
                ),
                series: [
                  LineSeries<TypeDataChart, String>(
                    name: "Income",
                    color: kGreenColor,
                    markerSettings: const MarkerSettings(isVisible: true),
                    onRendererCreated: (controller) {},
                    onPointLongPress: (pointInteractionDetails) {},
                    dataSource: dChart,
                    xValueMapper: (TypeDataChart sales, _) => sales.periode,
                    yValueMapper: (TypeDataChart sales, _) => sales.totalIncome,
                    dataLabelSettings: DataLabelSettings(
                      isVisible: true,
                      // Custom formatter untuk label data
                      builder: (data, point, series, pointIndex, seriesIndex) {
                        final value = data.totalIncome;
                        return Text(formatCurrency(value));
                      },
                    ),
                  ),
                  LineSeries<TypeDataChart, String>(
                    name: "Expense",
                    color: kRedColor,
                    markerSettings: const MarkerSettings(isVisible: true),
                    onRendererCreated: (controller) {},
                    onPointLongPress: (pointInteractionDetails) {},
                    dataSource: dChart,
                    xValueMapper: (TypeDataChart sales, _) => sales.periode,
                    yValueMapper: (TypeDataChart sales, _) =>
                        sales.totalExpense,
                    dataLabelSettings: DataLabelSettings(
                      isVisible: true,
                      // Custom formatter untuk label data
                      builder: (data, point, series, pointIndex, seriesIndex) {
                        final value = data.totalExpense;
                        return Text(formatCurrency(value));
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _categoryListSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(
            bottom: 10,
            left: defaultMargin,
            right: defaultMargin,
          ),
          child: Text(
            "Last transaction",
            style: blackTextStyle.copyWith(fontSize: 15, fontWeight: semibold),
          ),
        ),
        SizedBox(
          height: 500,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: BlocBuilder<TransactionViewModel, TransactionState>(
              builder: (context, state) {
                if (state is TransactionLoading) {
                } else if (state is TransactionSuccess) {
                  return Column(
                    children: state.listItemTransaction.data.map((everyItem) {
                      return TransactionItem(
                        sId: everyItem.sId,
                        nominal: everyItem.totalAmount,
                        transactionCode: everyItem.transactionCode,
                        datetime: everyItem.date,
                        title: everyItem.categoryName,
                        notes: everyItem.note,
                        isIncome: everyItem.typeName,
                        paddingHorizontal: defaultMargin,
                        color: Colors.grey[100]!,
                      );
                    }).toList(),
                  );
                }
                return const Column(
                  children: [
                    TransactionItem(
                      sId: "1",
                      transactionCode: "CFW-DS66XNSNDHI",
                      nominal: 500,
                      datetime: "Aug 24, 2025, 8:10 AM",
                      title: "Freelance",
                      isIncome: "income",
                      notes: "",
                    ),
                    TransactionItem(
                      sId: "2",
                      nominal: 500,
                      transactionCode: "CFW-DS66XNSNDHI",
                      datetime: "Aug 24, 2025, 9:10 AM",
                      title: "Freelance",
                      isIncome: "expense",
                      notes: "",
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
