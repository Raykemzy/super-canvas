import 'package:flutter/material.dart';

class GradientText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final LinearGradient gradient;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final Duration animationDuration;

  const GradientText({
    super.key,
    required this.text,
    this.style,
    required this.gradient,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.animationDuration = const Duration(seconds: 5),
  });

  @override
  State<GradientText> createState() => _GradientTextState();
}

class _GradientTextState extends State<GradientText>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    
    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    // Start the animation and make it reverse
    _animationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            // Create a more stable gradient animation
            final colors = widget.gradient.colors;
            if (colors.length < 2) return widget.gradient.createShader(bounds);
            
            // Calculate gradient stops that move smoothly and match colors length
            final progress = _animation.value;
            final stops = <double>[];
            
            // Generate stops based on the number of colors
            for (int i = 0; i < colors.length; i++) {
              final stop = (progress + (i * 0.3)).clamp(0.0, 1.0);
              stops.add(stop);
            }
            
            return LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: colors,
              stops: stops,
            ).createShader(bounds);
          },
          child: Text(
            widget.text,
            style: (widget.style?.copyWith(
              color: Colors.white,
              fontSize: (widget.style?.fontSize ?? 48) * 1.2,
              // shadows: [
              //   // 3D effect with multiple shadow layers
              //   Shadow(
              //     offset: const Offset(2, 2),
              //     blurRadius: 4,
              //     color: Colors.black.withValues(alpha: 0.8),
              //   ),
              //   Shadow(
              //     offset: const Offset(4, 4),
              //     blurRadius: 8,
              //     color: Colors.black.withValues(alpha: 0.6),
              //   ),
              //   Shadow(
              //     offset: const Offset(6, 6),
              //     blurRadius: 12,
              //     color: Colors.black.withValues(alpha: 0.4),
              //   ),
              //   Shadow(
              //     offset: const Offset(8, 8),
              //     blurRadius: 16,
              //     color: Colors.black.withValues(alpha: 0.2),
              //   ),
              // ],
            ) ?? 
            const TextStyle(
              color: Colors.white,
              fontSize: 57.6, // 48 * 1.2
              shadows: [
                Shadow(
                  offset: Offset(2, 2),
                  blurRadius: 4,
                  color: Colors.black54,
                ),
                Shadow(
                  offset: Offset(4, 4),
                  blurRadius: 8,
                  color: Colors.black38,
                ),
                Shadow(
                  offset: Offset(6, 6),
                  blurRadius: 12,
                  color: Colors.black26,
                ),
                Shadow(
                  offset: Offset(8, 8),
                  blurRadius: 16,
                  color: Colors.black12,
                ),
              ],
            )),
            textAlign: widget.textAlign,
            maxLines: widget.maxLines,
            overflow: widget.overflow,
          ),
        );
      },
    );
  }
}
