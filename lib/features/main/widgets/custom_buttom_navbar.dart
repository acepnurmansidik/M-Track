import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tracking/core/theme/app_theme.dart';
import 'package:tracking/core/utils/formatters.dart';
import 'package:tracking/features/main/view_models/page_view_model.dart';

class CustomButtomNavbar extends StatelessWidget {
  const CustomButtomNavbar({super.key});

  static const double _height = 65;

  @override
  Widget build(BuildContext context) {
    final currentPage = context.watch<PageViewModel>().state;
    final screenWidth = MediaQuery.sizeOf(context).width;
    // Ruang untuk home indicator iPhone / gesture bar Android (edge-to-edge).
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    Widget menuItems({required String iconName, required int index}) {
      final isSelected = currentPage == index;
      final color = isSelected ? kPrimaryV2Color : kGreyColor;

      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => context.read<PageViewModel>().setPage(index),
        child: SizedBox(
          height: _height,
          width: screenWidth / 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 26,
                width: 26,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/$iconName.png'),
                    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                toTitleCase(iconName),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: blackTextStyle.copyWith(fontSize: 13, color: color),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      width: screenWidth,
      height: _height + bottomInset,
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: kWhiteColor,
        border: Border(
          top: BorderSide(width: 1, color: kGreyColor.withValues(alpha: .25)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          menuItems(iconName: 'home', index: 0),
          menuItems(iconName: 'wallet', index: 1),
          menuItems(iconName: 'activity', index: 2),
          menuItems(iconName: 'profile', index: 3),
        ],
      ),
    );
  }
}
