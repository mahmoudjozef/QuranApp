import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:quran_app/Screens/homeScreen/taps/HadithTap/models/HadithRes.dart';
import 'package:quran_app/utils/AppColor.dart';
import 'package:quran_app/utils/AppStyles.dart';
import 'package:quran_app/utils/AssetsApp.dart';

class Hadithdetailsscreen extends StatelessWidget {
  const Hadithdetailsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as HadithRes;
    return Scaffold(
      backgroundColor: AppColor.blackColor,
      appBar: AppBar(
        backgroundColor: AppColor.blackColor,
        iconTheme: const IconThemeData(color: AppColor.primary),
        title: Text('Hadith', style: AppStyles.w700primary.copyWith(fontSize: 20)),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final cornerWidth = math.min(48.0, constraints.maxWidth * 0.13);
          final fontSize = constraints.maxWidth < 420 ? 18.0 : 20.0;
          return Scrollbar(
            thumbVisibility: true,
            child: SingleChildScrollView(
              primary: true,
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(AssetsApp.MaskSuoraLift, width: cornerWidth),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                              child: Text(
                                args.title.trim(),
                                textDirection: TextDirection.rtl,
                                textAlign: TextAlign.center,
                                style: AppStyles.bold24primary.copyWith(fontSize: 20, height: 1.3),
                              ),
                            ),
                          ),
                          Image.asset(AssetsApp.MaskSuoraRight, width: cornerWidth),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        args.content.trim(),
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.right,
                        style: AppStyles.bold24primary.copyWith(fontSize: fontSize, height: 1.75),
                      ),
                      const SizedBox(height: 24),
                      Image.asset(AssetsApp.Mosque, height: 65, fit: BoxFit.contain),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
