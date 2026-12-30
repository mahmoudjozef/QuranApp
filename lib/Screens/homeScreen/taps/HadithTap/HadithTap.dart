import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:quran_app/Screens/homeScreen/taps/HadithTap/Widget/CarouselSliderUI.dart';
import 'package:quran_app/utils/AppColor.dart';

class HadithTap extends StatefulWidget {
  const HadithTap({super.key});

  @override
  State<HadithTap> createState() => _HadithTapState();
}

class _HadithTapState extends State<HadithTap> {
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            Expanded(
              child: Center(
                child: CarouselSlider(
                  carouselController: _controller,
                  options: CarouselOptions(
                    height: math.min(618.0, math.max(1.0, constraints.maxHeight - 44)),
                    viewportFraction: 0.88,
                  ),
                  items: List.generate(50, (index) => CarouselSliderUi(index: index)),
                ),
              ),
            ),
            SizedBox(
              height: 44,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    tooltip: 'Previous hadith',
                    icon: const Icon(Icons.chevron_left_rounded, color: AppColor.primary),
                    onPressed: () => _controller.previousPage(),
                  ),
                  const SizedBox(width: 14),
                  IconButton(
                    tooltip: 'Next hadith',
                    icon: const Icon(Icons.chevron_right_rounded, color: AppColor.primary),
                    onPressed: () => _controller.nextPage(),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
