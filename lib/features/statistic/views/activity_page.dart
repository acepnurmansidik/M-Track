import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:tracking/core/theme/app_theme.dart';
import 'package:tracking/core/utils/formatters.dart';
import 'package:tracking/core/widgets/category_error_item.dart';
import 'package:tracking/features/statistic/view_models/chart_categories_view_model.dart';
import 'package:tracking/features/statistic/widgets/category_item.dart';
import 'package:tracking/features/statistic/widgets/category_list_loading.dart';
import 'package:tracking/features/transaction/view_models/transaction_view_model.dart';

class ActivityPage extends StatefulWidget {
  const ActivityPage({super.key});

  @override
  State<ActivityPage> createState() => _ActivityPageState();
}

class CategoryDataChart {
  CategoryDataChart(
    this.periode,
    this.totalEntertaiment,
    this.totalFoodDrink,
    this.totalFreelance,
    this.totalSalaryMonthly,
    this.totalOther,
    this.totalInvestment,
    this.totalTransportation,
    this.totalBonuses,
    this.totalShopping,
  );
  final String periode;
  final int totalEntertaiment;
  final int totalFoodDrink;
  final int totalFreelance;
  final int totalSalaryMonthly;
  final int totalOther;
  final int totalInvestment;
  final int totalTransportation;
  final int totalBonuses;
  final int totalShopping;
}

class _ActivityPageState extends State<ActivityPage> {
  int selectedIndexFilter = 3;

  List<CategoryDataChart> newGetCategoryDataChart = [
    CategoryDataChart('Jan 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Feb 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Mar 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Apr 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Mei 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Jun 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Jul 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
  ];

  List<CategoryDataChart> getCategoryDataChart = [
    CategoryDataChart('Jan 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Feb 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Mar 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Apr 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Mei 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Jun 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
    CategoryDataChart('Jul 2025', 0, 0, 0, 0, 0, 0, 0, 0, 0),
  ];

  @override
  void initState() {
    super.initState();
    context.read<ChartCategoriesViewModel>().fetchInitate("1Y");
  }

  @override
  Widget build(BuildContext context) {
    // Hormati status bar / notch / Dynamic Island di iOS & Android.
    final topPadding = math.max(50.0, MediaQuery.paddingOf(context).top + 10);

    return ListView(
      padding: EdgeInsets.only(
        left: defaultMargin,
        right: defaultMargin,
        top: topPadding,
        bottom: 30,
      ),
      children: [
        _selectedFilterSection(),
        _chartCategorySection(),
        _categoryListSection(),
      ],
    );
  }

  Widget _selectedFilterSection() {
    Widget filterItem(String title, int index) {
      return GestureDetector(
        onTap: () {
          if (selectedIndexFilter == index) return;
          setState(() {
            selectedIndexFilter = index;
          });
          context.read<ChartCategoriesViewModel>().fetchInitate(title);
        },
        child: Container(
          width: 65,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: index == selectedIndexFilter
                ? kPrimaryV2Color
                : Colors.transparent,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Text(
            title,
            style: blackTextStyle.copyWith(
              fontSize: 14,
              fontWeight: bold,
              color: index == selectedIndexFilter
                  ? kWhiteColor
                  : kBlackColor.withValues(alpha: .8),
              letterSpacing: 2,
            ),
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(left: 45, right: 45, bottom: 30),
      decoration: BoxDecoration(
        color: kGreyColor.withValues(alpha: .2),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          filterItem("1M", 0),
          filterItem("3M", 1),
          filterItem("6M", 2),
          filterItem("1Y", 3),
        ],
      ),
    );
  }

  Widget _chartCategorySection() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: BlocBuilder<ChartCategoriesViewModel, ChartCategoriesState>(
        builder: (context, state) {
          if (state is ChartCategoriesLoading) {
          } else if (state is ChartCategoriesSuccess) {
            final List<CategoryDataChart> dChartCategoiresPeriode = state
                .categoryPeriode
                .data
                .map((everyItem) {
                  return CategoryDataChart(
                    everyItem.periode,
                    everyItem.totalEntertaiment,
                    everyItem.totalFoodDrink,
                    everyItem.totalFreelance,
                    everyItem.totalSalaryMonthly,
                    everyItem.totalOther,
                    everyItem.totalInvestment,
                    everyItem.totalTransportation,
                    everyItem.totalBonuses,
                    everyItem.totalShopping,
                  );
                })
                .toList();

            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              height: 280,
              width: (dChartCategoiresPeriode.length * 65) + 100,
              child: SfCartesianChart(
                tooltipBehavior: TooltipBehavior(enable: true, shared: true),
                margin: const EdgeInsets.all(0),
                enableMultiSelection: true,
                plotAreaBorderWidth: 0,
                primaryXAxis: const CategoryAxis(
                  majorGridLines: MajorGridLines(width: 0),
                  axisLine: AxisLine(width: 0),
                  majorTickLines: MajorTickLines(size: 0),
                ),
                primaryYAxis: const NumericAxis(
                  isVisible: false,
                  interval: 100000,
                  majorGridLines: MajorGridLines(width: 0),
                  axisLine: AxisLine(width: 0),
                  majorTickLines: MajorTickLines(size: 0),
                ),
                series: <CartesianSeries>[
                  ColumnSeries<CategoryDataChart, String>(
                    name: "Entertaiment",
                    width: .80,
                    dataSource: dChartCategoiresPeriode,
                    xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                    yValueMapper: (CategoryDataChart chart, _) =>
                        chart.totalEntertaiment,
                    dataLabelMapper: (CategoryDataChart chart, index) {
                      return formatCurrency(chart.totalEntertaiment);
                    },
                  ),
                  ColumnSeries<CategoryDataChart, String>(
                    name: "Food & Drink",
                    width: .80,
                    dataSource: dChartCategoiresPeriode,
                    xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                    yValueMapper: (CategoryDataChart chart, _) =>
                        chart.totalFoodDrink,
                    dataLabelMapper: (CategoryDataChart chart, index) {
                      return formatCurrency(chart.totalFoodDrink);
                    },
                  ),
                  ColumnSeries<CategoryDataChart, String>(
                    name: "Freelance",
                    width: .80,
                    dataSource: dChartCategoiresPeriode,
                    xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                    yValueMapper: (CategoryDataChart chart, _) =>
                        chart.totalFreelance,
                    dataLabelMapper: (CategoryDataChart chart, index) {
                      return formatCurrency(chart.totalFreelance);
                    },
                  ),
                  ColumnSeries<CategoryDataChart, String>(
                    name: "Salary Monthly",
                    width: .80,
                    dataSource: dChartCategoiresPeriode,
                    xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                    yValueMapper: (CategoryDataChart chart, _) =>
                        chart.totalSalaryMonthly,
                    dataLabelSettings: const DataLabelSettings(isVisible: true),
                    dataLabelMapper: (CategoryDataChart chart, index) {
                      return formatCurrency(chart.totalSalaryMonthly);
                    },
                  ),
                  ColumnSeries<CategoryDataChart, String>(
                    name: "Other",
                    width: .80,
                    dataSource: dChartCategoiresPeriode,
                    xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                    yValueMapper: (CategoryDataChart chart, _) =>
                        chart.totalOther,
                    dataLabelSettings: const DataLabelSettings(isVisible: true),
                    dataLabelMapper: (CategoryDataChart chart, index) {
                      return formatCurrency(chart.totalOther);
                    },
                  ),
                  ColumnSeries<CategoryDataChart, String>(
                    name: "Investment",
                    width: .80,
                    dataSource: dChartCategoiresPeriode,
                    xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                    yValueMapper: (CategoryDataChart chart, _) =>
                        chart.totalInvestment,
                    dataLabelSettings: const DataLabelSettings(isVisible: true),
                    dataLabelMapper: (CategoryDataChart chart, index) {
                      return formatCurrency(chart.totalInvestment);
                    },
                  ),
                  ColumnSeries<CategoryDataChart, String>(
                    name: "Transportation",
                    width: .80,
                    dataSource: dChartCategoiresPeriode,
                    xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                    yValueMapper: (CategoryDataChart chart, _) =>
                        chart.totalTransportation,
                    dataLabelSettings: const DataLabelSettings(isVisible: true),
                    dataLabelMapper: (CategoryDataChart chart, index) {
                      return formatCurrency(chart.totalTransportation);
                    },
                  ),
                  ColumnSeries<CategoryDataChart, String>(
                    name: "Bonuses",
                    width: .80,
                    dataSource: dChartCategoiresPeriode,
                    xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                    yValueMapper: (CategoryDataChart chart, _) =>
                        chart.totalBonuses,
                    dataLabelSettings: const DataLabelSettings(isVisible: true),
                    dataLabelMapper: (CategoryDataChart chart, index) {
                      return formatCurrency(chart.totalBonuses);
                    },
                  ),
                  ColumnSeries<CategoryDataChart, String>(
                    name: "Shopping",
                    width: .80,
                    dataSource: dChartCategoiresPeriode,
                    xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                    yValueMapper: (CategoryDataChart chart, _) =>
                        chart.totalShopping,
                    dataLabelSettings: const DataLabelSettings(isVisible: true),
                    dataLabelMapper: (CategoryDataChart chart, index) {
                      return formatCurrency(chart.totalShopping);
                    },
                  ),
                ],
              ),
            );
          }

          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            height: 280,
            width: (getCategoryDataChart.length * 65) + 100,
            child: SfCartesianChart(
              tooltipBehavior: TooltipBehavior(enable: true),
              margin: const EdgeInsets.all(0),
              enableMultiSelection: true,
              plotAreaBorderWidth: 0,
              primaryXAxis: const CategoryAxis(
                majorGridLines: MajorGridLines(width: 0),
                axisLine: AxisLine(width: 0),
                majorTickLines: MajorTickLines(size: 0),
              ),
              primaryYAxis: const NumericAxis(
                isVisible: false,
                interval: 10,
                majorGridLines: MajorGridLines(width: 0),
                axisLine: AxisLine(width: 0),
                majorTickLines: MajorTickLines(size: 0),
              ),
              series: <CartesianSeries>[
                ColumnSeries<CategoryDataChart, String>(
                  name: "Entertaiment",
                  width: .80,
                  dataSource: getCategoryDataChart,
                  xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                  yValueMapper: (CategoryDataChart chart, _) =>
                      chart.totalEntertaiment,
                  dataLabelSettings: const DataLabelSettings(isVisible: true),
                ),
                ColumnSeries<CategoryDataChart, String>(
                  name: "Food & Drink",
                  width: .80,
                  dataSource: getCategoryDataChart,
                  xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                  yValueMapper: (CategoryDataChart chart, _) =>
                      chart.totalFoodDrink,
                  dataLabelSettings: const DataLabelSettings(isVisible: true),
                ),
                ColumnSeries<CategoryDataChart, String>(
                  name: "Freelance",
                  width: .80,
                  dataSource: getCategoryDataChart,
                  xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                  yValueMapper: (CategoryDataChart chart, _) =>
                      chart.totalFreelance,
                  dataLabelSettings: const DataLabelSettings(isVisible: true),
                ),
                ColumnSeries<CategoryDataChart, String>(
                  name: "Salary Monthly",
                  width: .80,
                  dataSource: getCategoryDataChart,
                  xValueMapper: (CategoryDataChart chart, _) => chart.periode,
                  yValueMapper: (CategoryDataChart chart, _) =>
                      chart.totalSalaryMonthly,
                  dataLabelSettings: const DataLabelSettings(isVisible: true),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _categoryListSection() {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Category', style: greyTextStyle.copyWith(fontSize: 14)),
          const SizedBox(height: 15),
          BlocBuilder<TransactionViewModel, TransactionState>(
            builder: (context, state) {
              if (state is TransactionLoading) {
                return const Column(
                  children: [
                    CategoryListLoading(),
                    CategoryListLoading(),
                    CategoryListLoading(),
                  ],
                );
              } else if (state is TransactionSuccess) {
                return Column(
                  children: state.categoryTransaction.data.map((everyCatItem) {
                    return CategoryItem(
                      nominal: everyCatItem.totalAmount,
                      title: everyCatItem.category,
                    );
                  }).toList(),
                );
              }
              return const Column(
                children: [
                  CategoryErrorItem(),
                  CategoryErrorItem(),
                  CategoryErrorItem(),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
