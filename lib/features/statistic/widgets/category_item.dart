import 'package:material_ui/material_ui.dart';
import 'package:tracking/core/theme/app_theme.dart';
import 'package:tracking/core/utils/formatters.dart';

class CategoryItem extends StatefulWidget {
  final String title;
  final int nominal;

  const CategoryItem({super.key, required this.nominal, required this.title});

  @override
  State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              color: kWhiteColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    'assets/${widget.title.replaceAll(" ", "").toLowerCase()}_pulsar.png',
                  ),
                  // Ikon kategori baru yang belum ada di assets
                  // cukup tidak ditampilkan, bukan error.
                  onError: (exception, stackTrace) {},
                ),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  toTitleCase(widget.title),
                  style: blackTextStyle.copyWith(
                    fontWeight: semibold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  formatCurrency(widget.nominal),
                  style: greyTextStyle.copyWith(fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
