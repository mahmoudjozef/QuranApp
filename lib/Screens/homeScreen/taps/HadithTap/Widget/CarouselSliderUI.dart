import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quran_app/Screens/homeScreen/taps/HadithTap/models/HadithRes.dart';
import 'package:quran_app/utils/AppColor.dart';
import 'package:quran_app/utils/AppRouts.dart';
import 'package:quran_app/utils/AppStyles.dart';
import 'package:quran_app/utils/AssetsApp.dart';

class CarouselSliderUi extends StatefulWidget {
  const CarouselSliderUi({super.key, required this.index});

  final int index;

  @override
  State<CarouselSliderUi> createState() => _CarouselSliderUiState();
}

class _CarouselSliderUiState extends State<CarouselSliderUi> {
  HadithRes? Hadith;

  @override
  void initState() {
    super.initState();
    lodeHadithFile(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
      child: InkWell(
        onTap: Hadith == null ? null : () => Navigator.pushNamed(
          context,
          AppRouts.hadithDetailsRouteNamed,
          arguments: Hadith,
        ),
        child: Container(
          padding: EdgeInsets.all(10),
          height: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppColor.primary,
            image: DecorationImage(
              image: AssetImage(AssetsApp.hadithCardBackGroundItem),
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset(AssetsApp.leftCorner, width: 28, height: 32, fit: BoxFit.contain),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        Hadith?.title.trim() ?? '',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: AppStyles.bold24black.copyWith(fontSize: 16),
                      ),
                    ),
                  ),
                  Image.asset(AssetsApp.rightCorner, width: 28, height: 32, fit: BoxFit.contain),
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  primary: false,
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 2),
                  child: Text(
                    Hadith?.content ?? '',
                    style: AppStyles.bold24black.copyWith(fontSize: 16, height: 1.5),
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.right,
                  ),
                ),
              ),
              Image.asset(AssetsApp.Mosque, height: 44, fit: BoxFit.contain),
            ],
          ),
        ),
      ),
    );
  }

  void lodeHadithFile(int index) async {
    String Files = await rootBundle.loadString(
      'assets/Files/Hadeeth/h${index + 1}.txt',
    );
    String title = Files.substring(0, Files.indexOf('\n'));
    String content = Files.substring(Files.indexOf('\n'));
    if (!mounted) return;
    setState(() => Hadith = HadithRes(content: content, title: title));
  }
}
