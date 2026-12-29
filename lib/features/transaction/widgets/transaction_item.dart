import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tracking/core/theme/app_theme.dart';
import 'package:tracking/core/utils/formatters.dart';
import 'package:tracking/core/utils/page_route.dart';
import 'package:tracking/core/widgets/slide_edit_backgroud.dart';
import 'package:tracking/core/widgets/slide_remove_backgroud.dart';
import 'package:tracking/features/transaction/view_models/action_delete_view_model.dart';
import 'package:tracking/features/transaction/views/detail_transaction_page.dart';

class TransactionItem extends StatelessWidget {
  final String sId;
  final String title;
  final String transactionCode;
  final String isIncome;
  final int nominal;
  final String datetime;
  final String notes;
  final double paddingHorizontal;
  final Color color;
  final bool isActiveDismissible;

  const TransactionItem({
    super.key,
    required this.sId,
    required this.nominal,
    required this.transactionCode,
    required this.datetime,
    required this.title,
    required this.notes,
    required this.isIncome,
    this.paddingHorizontal = 0,
    this.isActiveDismissible = true,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          createRoute(
            DetailTransactionPage(
              title: title,
              type: isIncome,
              date: datetime,
              totalAmount: nominal,
              notes: notes,
              transactionId: transactionCode,
            ),
          ),
        );
      },
      child: Dismissible(
        key: Key(sId),
        direction: isActiveDismissible
            ? DismissDirection.horizontal
            : DismissDirection.none,
        background: const SlideEditBackgroud(),
        secondaryBackground: const SlideRemoveBackgroud(),
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.endToStart) {
            // Dragged to the left
            // return cancelBtn(true, sId);
            context.read<ActionDeleteViewModel>().activate('/transaction/$sId');
            // Item tidak langsung dihapus dari list; penghapusan dilakukan
            // setelah countdown "Undo" di MainPage selesai.
            return false;
          } else {
            // Dragged to the right
            // return Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => TransactionPage(
            //       transactions: transaction,
            //       isEdit: true,
            //     ),
            //   ),
            // );
            // return cancelBtn(false);
          }
          return false;
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: 16,
            horizontal: paddingHorizontal,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        'assets/${title.replaceAll(" ", "").toLowerCase()}.png',
                      ),
                      // Ikon kategori baru yang belum ada di assets
                      // cukup tidak ditampilkan, bukan error.
                      onError: (exception, stackTrace) {},
                      colorFilter: ColorFilter.mode(
                        kPrimaryV2Color, // Warna biru yang diinginkan
                        BlendMode
                            .srcATop, // Mode blending yang tepat untuk tint
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      toTitleCase(title),
                      style: blackTextStyle.copyWith(
                        fontWeight: semibold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(datetime, style: greyTextStyle.copyWith(fontSize: 12)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${isIncome == "income" ? "+" : "-"}${formatRupiah(nominal)}',
                    style: blackTextStyle.copyWith(
                      fontWeight: semibold,
                      color: isIncome == "income" ? kGreenColor : kRedColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
