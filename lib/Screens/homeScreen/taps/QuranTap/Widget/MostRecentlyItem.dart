import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:quran_app/Screens/homeScreen/taps/QuranTap/model/QuranRes.dart';
import 'package:quran_app/Screens/homeScreen/taps/QuranTap/model/shared_preferences.dart';
import 'package:quran_app/utils/AppColor.dart';
import 'package:quran_app/utils/AppRouts.dart';
import 'package:quran_app/utils/AppStyles.dart';
import 'package:quran_app/utils/AssetsApp.dart';

class MostRecentlyItem extends StatefulWidget {
  const MostRecentlyItem({super.key});

  @override
  State<MostRecentlyItem> createState() => _MostRecentlyItemState();
}

class _MostRecentlyItemState extends State<MostRecentlyItem> {
  List<int> mostRecentList = [];

  @override
  void initState() {
    super.initState();
    loadRecent();
  }

  Future<void> loadRecent() async {
    final recent = await getListSura();
    if (!mounted) return;
    setState(() => mostRecentList = recent);
  }

  @override
  Widget build(BuildContext context) {
    if (mostRecentList.isEmpty) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = math.min(250.0, constraints.maxWidth);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Most Recently', style: AppStyles.bold16white),
            const SizedBox(height: 6),
            SizedBox(
              height: 112,
              child: ListView.separated(
                primary: false,
                scrollDirection: Axis.horizontal,
                itemCount: mostRecentList.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final realIndex = mostRecentList[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () async {
                      await saveListSura(realIndex);
                      if (!context.mounted) return;
                      await Navigator.pushNamed(
                        context,
                        AppRouts.quranDetailsRouteNamed,
                        arguments: realIndex,
                      );
                      if (mounted) await loadRecent();
                    },
                    child: Container(
                      width: cardWidth,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColor.primary,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  QuranRes.englishQuranSurahs[realIndex],
                                  style: AppStyles.bold24black.copyWith(fontSize: 18),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  QuranRes.arabicAuranSuras[realIndex],
                                  style: AppStyles.bold24black.copyWith(fontSize: 18),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  "${QuranRes.verses[realIndex]} Verses",
                                  style: AppStyles.bold16black.copyWith(fontSize: 14),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          Image.asset(AssetsApp.mostRecent,
                            width: math.min(72.0, cardWidth * 0.28),
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
