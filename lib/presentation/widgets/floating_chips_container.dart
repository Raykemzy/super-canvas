import 'package:flutter/material.dart';
import 'floating_chip.dart';

class FloatingChipsContainer extends StatelessWidget {
  final List<String> chipTexts;
  final List<VoidCallback?> onTapCallbacks;
  final double height;
  final EdgeInsets? padding;

  const FloatingChipsContainer({
    super.key,
    required this.chipTexts,
    required this.onTapCallbacks,
    this.height = 150,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final containerHeight = screenHeight * 0.4;
    
    return SizedBox(
      width: double.infinity,
      height: containerHeight,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Wrap(
          spacing: 16.0,
          runSpacing: 16.0,
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: List.generate(
            chipTexts.length,
            (index) => FloatingChip(
              text: chipTexts[index],
              animationSeed: index,
              onTap: index < onTapCallbacks.length ? onTapCallbacks[index] : null,
            ),
          ),
        ),
      ),
    );
  }
}
