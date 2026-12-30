import 'package:flutter/material.dart';
import 'package:quran_app/Screens/homeScreen/taps/QuranTap/model/QuranRes.dart';
import 'package:quran_app/Screens/homeScreen/taps/QuranTap/model/shared_preferences.dart';
import 'package:quran_app/utils/AppRouts.dart';
import 'package:quran_app/utils/AppStyles.dart';

class SurasListWidget extends StatelessWidget {
  const SurasListWidget({
    super.key,
    required this.filterList,
    this.onSurahOpened,
  });

  final List<int> filterList;
  final VoidCallback? onSurahOpened;

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: filterList.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final realIndex = filterList[index];
        return InkWell(
          onTap: () async {
            await saveListSura(realIndex);
            if (!context.mounted) return;
            await Navigator.pushNamed(
              context,
              AppRouts.quranDetailsRouteNamed,
              arguments: realIndex,
            );
            if (context.mounted) onSurahOpened?.call();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              children: [
                SizedBox(
                  width: 40,
                  height: 40,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset('assets/images/sur_number_frame.png',
                        fit: BoxFit.contain,
                      ),
                      Text('${realIndex + 1}', style: AppStyles.bold16white),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        QuranRes.englishQuranSurahs[realIndex],
                        style: AppStyles.bold20white.copyWith(fontSize: 16),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(QuranRes.verses[realIndex],
                        style: AppStyles.bold16white.copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      QuranRes.arabicAuranSuras[realIndex],
                      textAlign: TextAlign.right,
                      style: AppStyles.bold20white.copyWith(fontSize: 17),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
