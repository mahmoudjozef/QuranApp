import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:quran_app/utils/AppStyles.dart';
import 'package:quran_app/utils/AssetsApp.dart';

class SebhaTap extends StatefulWidget {
  SebhaTap({super.key});

  @override
  State<SebhaTap> createState() => _SebhaTapState();
}

class _SebhaTapState extends State<SebhaTap> {
  double turns = 0.0;

  int counter = 0;

  int index = 0;

  List<String> Sebha = [
    'سبحان الله', // 33 مرة
    'الحمد لله', // 33 مرة
    'لا إله إلا الله', // 33 مرة
    'الله أكبر', // 33 مرة
    'سبحان الله وبحمده',
    'سبحان الله العظيم',
    'لا حول ولا قوة إلا بالله',
    'أستغفر الله',
    'اللهم صلِّ على محمد',
  ];

  void _increment() {
    setState(() {
      turns += 1 / 33;
      counter++;
      if (counter == 33) {
        counter = 0;
        index = (index + 1) % Sebha.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final availableHeight = math.max(0.0, constraints.maxHeight - 16);
          final contentWidth = math.min(480.0, math.max(0.0, constraints.maxWidth - 8));
          final verseHeight = (availableHeight * 0.10).clamp(32.0, 52.0).toDouble();
          final stemHeight = (availableHeight * 0.15).clamp(44.0, 84.0).toDouble();
          final ringSize = math.min(
            contentWidth,
            math.max(145.0, availableHeight - verseHeight - stemHeight - 22),
          );

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: contentWidth,
                  minHeight: availableHeight,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset(
                      AssetsApp.textSebhaBody,
                      height: verseHeight,
                      width: contentWidth * 0.96,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 8),
                    Image.asset(
                      AssetsApp.SebhaBody2,
                      height: stemHeight,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _increment,
                      child: SizedBox.square(
                        dimension: ringSize,
                        child: Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            AnimatedRotation(
                              turns: turns,
                              duration: const Duration(milliseconds: 500),
                              child: Image.asset(
                                AssetsApp.SebhaBody1,
                                width: ringSize,
                                height: ringSize,
                                fit: BoxFit.contain,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: ringSize * 0.22,
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(Sebha[index], style: AppStyles.bold20white),
                                    const SizedBox(height: 4),
                                    Text('$counter', style: AppStyles.bold20white),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
