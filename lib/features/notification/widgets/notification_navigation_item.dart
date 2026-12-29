import 'package:material_ui/material_ui.dart';
import 'package:tracking/core/utils/page_route.dart';
import 'package:tracking/features/notification/views/notification_page.dart';

class NotificationNavigationItem extends StatelessWidget {
  final bool isShowNotif;
  const NotificationNavigationItem({super.key, required this.isShowNotif});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, createRoute(const NotificationPage()));
      },
      child: Stack(
        children: [
          Container(
            height: 40,
            width: 40,
            padding: const EdgeInsets.all(7),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.transparent,
            ),
            child: Image.asset('assets/notif.png'),
          ),
          isShowNotif
              ? Container(
                  height: 11,
                  width: 11,
                  margin: const EdgeInsets.only(top: 5, left: 20),
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red[400],
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
