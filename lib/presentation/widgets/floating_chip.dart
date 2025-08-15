import 'package:flutter/material.dart';

class FloatingChip extends StatefulWidget {
  final String text;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? textColor;
  final double? elevation;
  final EdgeInsets? padding;
  final int animationSeed;

  const FloatingChip({
    super.key,
    required this.text,
    this.onTap,
    this.backgroundColor,
    this.textColor,
    this.elevation,
    this.padding,
    this.animationSeed = 0,
  });

  @override
  State<FloatingChip> createState() => _FloatingChipState();
}

class _FloatingChipState extends State<FloatingChip>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();

    // Different animation patterns based on seed
    final seed = widget.animationSeed;
    final duration = Duration(milliseconds: 2000 + (seed * 500)); // 2s to 4.5s
    final offset = 6.0 + (seed * 2.0); // 6px to 12px
    final delay = seed * 0.3; // Staggered start times

    _animationController = AnimationController(duration: duration, vsync: this);

    _floatAnimation = Tween<double>(begin: 0.0, end: -offset).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: seed % 2 == 0 ? Curves.easeInOut : Curves.elasticOut,
      ),
    );

    // Start animation with delay for staggered effect
    Future.delayed(Duration(milliseconds: (delay * 1000).round()), () {
      if (mounted) {
        _animationController.repeat(reverse: true);
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _floatAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: GestureDetector(
            onTap: widget.onTap,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 150),
              padding:
                  widget.padding ??
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color:
                    widget.backgroundColor ??
                    const Color(0xFF1E2136).withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF8B5CF6).withValues(alpha: 0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                widget.text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: widget.textColor ?? const Color(0xFFFFFFFF),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
