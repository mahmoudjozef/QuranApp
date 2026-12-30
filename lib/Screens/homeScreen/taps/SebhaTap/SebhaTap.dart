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
          final maxRingWidth =
              math.min(340.0, math.max(0.0, constraints.maxWidth - 24));
          final ringSize = math.min(
            maxRingWidth,
            math.max(160.0, constraints.maxHeight - 144),
          );

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      AssetsApp.textSebhaBody,
                      height: 42,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 8),
                    Image.asset(
                      AssetsApp.SebhaBody2,
                      height: 64,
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
