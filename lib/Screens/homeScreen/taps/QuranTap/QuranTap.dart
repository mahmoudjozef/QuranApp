import 'package:flutter/material.dart';
import 'package:quran_app/Screens/homeScreen/Widets/TextFiled.dart';
import 'package:quran_app/Screens/homeScreen/taps/QuranTap/Widget/MostRecentlyItem.dart';
import 'package:quran_app/Screens/homeScreen/taps/QuranTap/Widget/SurasListWidget.dart';
import 'package:quran_app/Screens/homeScreen/taps/QuranTap/model/QuranRes.dart';
import 'package:quran_app/utils/AppStyles.dart';

class QuranTap extends StatefulWidget {
  QuranTap({super.key});

  @override
  State<QuranTap> createState() => _QuranTapState();
}

class _QuranTapState extends State<QuranTap> {
  List<int> filterList = List.generate(114, (index) => index);
  int recentRevision = 0;

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      thumbVisibility: true,
      child: CustomScrollView(
        primary: true,
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextField(onChanged: _search),
                  const SizedBox(height: 12),
                  MostRecentlyItem(key: ValueKey(recentRevision)),
                  const SizedBox(height: 12),
                  Text('Suras List', style: AppStyles.bold16white),
                ],
              ),
            ),
          ),
          if (filterList.isEmpty)
            SliverToBoxAdapter(
              child: Center(
                child: Text('No Data', style: AppStyles.bold20white),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 16),
              sliver: SurasListWidget(
                filterList: filterList,
                onSurahOpened: () {
                  if (mounted) setState(() => recentRevision++);
                },
              ),
            ),
        ],
      ),
    );
  }

  void _search(String value) {
    final query = value.trim().toLowerCase();
    setState(() {
      filterList = List.generate(114, (index) => index).where((index) {
        return QuranRes.arabicAuranSuras[index].contains(query) ||
            QuranRes.englishQuranSurahs[index].toLowerCase().contains(query);
      }).toList();
    });
  }
}
