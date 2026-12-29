import 'package:material_ui/material_ui.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:tracking/core/theme/app_theme.dart';
import 'package:tracking/core/utils/formatters.dart';

class DetailTransactionPage extends StatefulWidget {
  final String title;
  final String transactionId;
  final String type;
  final String date;
  final String currency;
  final String notes;
  final int totalAmount;
  const DetailTransactionPage({
    super.key,
    this.title = '',
    this.transactionId = '',
    this.type = '',
    this.date = '',
    this.totalAmount = 0,
    this.currency = 'idr',
    this.notes = '',
  });

  @override
  State<DetailTransactionPage> createState() => _DetailTransactionPageState();
}

class _DetailTransactionPageState extends State<DetailTransactionPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      backgroundColor: kSecondBaseColor,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 40),
        children: [_informationSection()],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      surfaceTintColor: kSecondBaseColor,
      backgroundColor: kSecondBaseColor,
      title: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.maybePop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.adaptive.arrow_back, color: Colors.black),
            ),
          ),
          Expanded(
            child: Text(
              toTitleCase("Detail transaction"),
              textAlign: TextAlign.center,
              style: blackTextStyle.copyWith(fontSize: 18),
            ),
          ),
          const SizedBox(width: 40, height: 40),
        ],
      ),
    );
  }

  Widget _informationSection() {
    Widget detailItem(String title, String subtitle) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              width: 1,
              color: kGreyColor.withValues(alpha: .3),
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: blackTextStyle.copyWith(fontSize: 14, color: kGreyColor),
            ),
            Text(
              subtitle,
              style: blackTextStyle.copyWith(
                fontSize: 14,
                fontWeight: semibold,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: defaultMargin, vertical: 30),
      margin: EdgeInsets.all(defaultMargin),
      decoration: BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 20),
            child: Column(
              children: [
                Container(
                  height: 60,
                  width: 60,
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        'assets/${widget.title.replaceAll(" ", "").toLowerCase()}.png',
                      ),
                      colorFilter: ColorFilter.mode(
                        kPrimaryV2Color,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                Text(
                  formatCurrency(widget.totalAmount),
                  style: blackTextStyle.copyWith(
                    fontWeight: semibold,
                    fontSize: 18,
                    color: widget.type.toLowerCase() == "income"
                        ? kGreenColor
                        : kRedColor,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  toTitleCase(widget.title),
                  style: greyTextStyle.copyWith(fontSize: 14),
                ),
              ],
            ),
          ),
          detailItem(
            "Transaction ID",
            truncateWithEllipsis(text: widget.transactionId, cutoff: 17),
          ),
          detailItem("Type", toTitleCase(widget.type)),
          detailItem("Date", widget.date),
          detailItem("Currency", widget.currency.toUpperCase()),
          detailItem("Total", formatCurrency(widget.totalAmount)),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 15),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(width: 1, color: Colors.transparent),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Notes:",
                      style: blackTextStyle.copyWith(
                        fontSize: 14,
                        color: kGreyColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  widget.notes,
                  style: blackTextStyle.copyWith(
                    fontSize: 14,
                    fontWeight: medium,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            // `PrettyQr` (deprecated) memakai typeNumber tetap sehingga
            // crash (InputTooLongException) bila data terlalu panjang.
            // `PrettyQrView.data` menentukan ukuran QR secara otomatis.
            child: SizedBox.square(
              dimension: 150,
              child: PrettyQrView.data(
                data: widget.transactionId.isEmpty ? '-' : widget.transactionId,
                errorCorrectLevel: QrErrorCorrectLevel.M,
                decoration: const PrettyQrDecoration(
                  shape: PrettyQrSmoothSymbol(color: kPrimaryV2Color),
                  // Logo di tengah QR code
                  image: PrettyQrDecorationImage(
                    image: AssetImage('assets/img_logo.png'),
                  ),
                ),
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox.shrink(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
