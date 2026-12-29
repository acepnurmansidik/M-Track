import 'package:material_ui/material_ui.dart';
import 'package:tracking/core/theme/app_theme.dart';

class CustomNotif extends StatelessWidget {
  final String errMsg;
  final bool isErr;
  const CustomNotif({super.key, required this.errMsg, this.isErr = false});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(
          left: defaultMargin,
          right: defaultMargin,
          // Di bawah status bar / notch / Dynamic Island.
          top: MediaQuery.paddingOf(context).top + 10,
        ),
        padding: EdgeInsets.only(
          left: defaultMargin,
          right: defaultMargin - 10,
          top: 10,
          bottom: 10,
        ),
        decoration: BoxDecoration(
          color: isErr ? kRedColor : kGreenColor,
          borderRadius: BorderRadius.circular(10),
        ),
        // `Flexible` sebelumnya dipakai di luar Row/Column sehingga
        // memicu error "Incorrect use of ParentDataWidget".
        child: Text(
          errMsg,
          style: whiteTextStyle.copyWith(fontSize: 14),
          softWrap: true,
        ),
      ),
    );
  }
}
