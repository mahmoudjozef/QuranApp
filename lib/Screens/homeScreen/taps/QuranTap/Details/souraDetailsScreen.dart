import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quran_app/Screens/homeScreen/taps/QuranTap/model/QuranRes.dart';
import 'package:quran_app/utils/AppColor.dart';
import 'package:quran_app/utils/AppStyles.dart';
import 'package:quran_app/utils/AssetsApp.dart';

class SouraDetailsScreen extends StatefulWidget {
  const SouraDetailsScreen({super.key});

  @override
  State<SouraDetailsScreen> createState() => _SouraDetailsScreenState();
}

class _SouraDetailsScreenState extends State<SouraDetailsScreen> {
  int? _index;
  List<String> verses = [];
  bool loading = true;
  bool hasError = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final index = ModalRoute.of(context)!.settings.arguments as int;
    if (_index == index) return;
    _index = index;
    _loadSouraFile(index);
  }

  Future<void> _loadSouraFile(int index) async {
    try {
      final content = await rootBundle.loadString('assets/Files/Suras/${index + 1}.txt');
      if (!mounted || _index != index) return;
      setState(() {
        verses = content.split('\n').where((line) => line.trim().isNotEmpty).toList();
        loading = false;
        hasError = false;
      });
    } catch (_) {
      if (!mounted || _index != index) return;
      setState(() {
        loading = false;
        hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final index = _index!;
    return Scaffold(
      backgroundColor: AppColor.blackColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final cornerWidth = math.min(48.0, constraints.maxWidth * 0.13);
          final fontSize = constraints.maxWidth < 420 ? 18.0 : 20.0;
          return Scrollbar(
            thumbVisibility: true,
            child: CustomScrollView(
              primary: true,
              slivers: [
                SliverAppBar(
                  floating: true,
                  pinned: false,
                  backgroundColor: AppColor.blackColor,
                  centerTitle: true,
                  iconTheme: const IconThemeData(color: AppColor.primary),
                  title: Text(
                    QuranRes.englishQuranSurahs[index],
                    style: AppStyles.bold24primary.copyWith(fontSize: 20),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(AssetsApp.MaskSuoraLift, width: cornerWidth),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                            child: Text(
                              QuranRes.arabicAuranSuras[index],
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.center,
                              style: AppStyles.bold24primary.copyWith(fontSize: 22),
                            ),
                          ),
                        ),
                        Image.asset(AssetsApp.MaskSuoraRight, width: cornerWidth),
                      ],
                    ),
                  ),
                ),
                if (loading)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(child: CircularProgressIndicator(color: AppColor.primary)),
                  )
                else if (hasError)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: TextButton(
                        onPressed: () {
                          setState(() { loading = true; hasError = false; });
                          _loadSouraFile(index);
                        },
                        child: const Text('Retry', style: TextStyle(color: AppColor.primary)),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 24),
                    sliver: SliverList.separated(
                      itemCount: verses.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, verseIndex) {
                        return Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 640),
                            child: Text(
                              '(${verseIndex + 1}) ${verses[verseIndex]}',
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.center,
                              style: AppStyles.bold20white.copyWith(
                                color: AppColor.primary,
                                fontSize: fontSize,
                                height: 1.65,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
