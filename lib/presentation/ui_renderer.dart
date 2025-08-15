import 'package:flutter/material.dart';
import '../domain/ui_component_model.dart';
import 'shared_widgets/index.dart';

class UiRenderer extends StatelessWidget {
  final UiPayloadModel payload;
  final Function(Map<String, dynamic>)? onSubmitted;
  final Function(String componentId, Map<String, dynamic> action)? onAction;
  final Map<String, dynamic>? componentState;

  const UiRenderer({
    super.key,
    required this.payload,
    this.onSubmitted,
    this.onAction,
    this.componentState,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _parseCanvasDecoration(),
      child: Column(
        children: payload.components?.map((component) => _buildWidget(component, onSubmitted)).toList() ?? [],
      ),
    );
  }

  Widget _buildWidget(UiComponentModel component, Function(Map<String, dynamic>)? onSubmitted) {
    final style = component.style?['className'] ?? '';
    final animation = component.style?['animation'] as String?;
    final borderRadius = component.style?['borderRadius'] as String?;
    final borderColor = component.style?['borderColor'] as String?;
    final actions = component.actions;
    
    Widget widget = _buildComponentWidget(component, style, borderRadius, borderColor, onSubmitted);
    
    // Check for animation in component state (triggered by actions)
    String? stateAnimation;
    if (componentState != null && onAction != null) {
      final componentId = component.props?['id'] ?? component.type;
      final state = componentState![componentId];
      if (state != null && state['animation'] != null) {
        stateAnimation = state['animation'] as String;
      }
    }
    
    // Apply animation if specified in style or state
    final animationToApply = stateAnimation ?? animation;
    if (animationToApply != null && animationToApply.isNotEmpty) {
      widget = _wrapWithAnimation(widget, animationToApply);
    }
    
    // Wrap with GestureDetector if actions are defined and onAction callback exists
    if (actions != null && onAction != null && actions['onTap'] != null) {
      final componentId = component.props?['id'] ?? component.type;
      final onTapAction = actions['onTap'] as Map<String, dynamic>;
      
      widget = GestureDetector(
        onTap: () => onAction!(componentId, onTapAction),
        child: widget,
      );
    }
    
    return widget;
  }

  Widget _buildComponentWidget(
    UiComponentModel component, 
    String style, 
    String? borderRadius, 
    String? borderColor,
    Function(Map<String, dynamic>)? onSubmitted
  ) {
    switch (component.type) {
      case 'form':
        return _buildForm(component, style, borderRadius, borderColor, onSubmitted);
      case 'text-input':
        return _buildTextInput(component, style, borderRadius, borderColor);
      case 'button':
        return _buildButton(component, style, borderRadius, borderColor);
      case 'h1':
        return _buildHeading(component, style, borderRadius, borderColor);
      case 'p':
        return _buildParagraph(component, style, borderRadius, borderColor);
      case 'div':
        return _buildDiv(component, style, borderRadius, borderColor, onSubmitted);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _wrapWithAnimation(Widget child, String animationType) {
    switch (animationType.toLowerCase()) {
      case 'shake':
        return _ShakeAnimation(child: child);
      case 'fade':
        return _FadeAnimation(child: child);
      case 'bounce':
        return _BounceAnimation(child: child);
      case 'slide':
        return _SlideAnimation(child: child);
      default:
        return child;
    }
  }

  Widget _buildForm(
    UiComponentModel component, 
    String style, 
    String? borderRadius, 
    String? borderColor,
    Function(Map<String, dynamic>)? onSubmitted
  ) {
    final formKey = GlobalKey<FormState>();
    final Map<String, TextEditingController> controllers = {};
    
    // Initialize controllers for text inputs
    if (component.children != null) {
      for (final child in component.children!) {
        if (child.type == 'text-input' && child.props?['name'] != null) {
          controllers[child.props!['name']] = TextEditingController();
        }
      }
    }

    return GlassmorphismCard(
      padding: _parseSpacing(style),
      margin: _parseSpacing(style),
      borderRadius: _parseBorderRadiusValue(borderRadius ?? style),
      borderColor: _parseBorderColor(borderColor),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: component.children?.map((child) => _buildWidget(child, onSubmitted)).toList() ?? [],
        ),
      ),
    );
  }

  Widget _buildTextInput(
    UiComponentModel component, 
    String style, 
    String? borderRadius, 
    String? borderColor
  ) {
    final placeholder = component.props?['placeholder'] ?? '';
    
    return Padding(
      padding: _parseSpacing(style),
      child: GlowTextField(
        controller: TextEditingController(),
        hintText: placeholder,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'This field is required';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildButton(
    UiComponentModel component, 
    String style, 
    String? borderRadius, 
    String? borderColor
  ) {
    final text = component.props?['text'] ?? 'Button';
    final type = component.props?['type'] ?? 'button';
    
    return Padding(
      padding: _parseSpacing(style),
      child: GradientButton(
        text: text,
        onPressed: type == 'submit' ? () {
          // Handle form submission
          if (onSubmitted != null) {
            // For now, just call with empty data
            onSubmitted!({});
          }
        } : null,
        colors: _parseButtonColors(style),
        width: double.infinity,
      ),
    );
  }

  Widget _buildHeading(
    UiComponentModel component, 
    String style, 
    String? borderRadius, 
    String? borderColor
  ) {
    final text = component.props?['text'] ?? '';
    
    return Padding(
      padding: _parseSpacing(style),
      child: Text(
        text,
        style: _parseTypography(style).copyWith(
          color: const Color(0xFFFFFFFF),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildParagraph(
    UiComponentModel component, 
    String style, 
    String? borderRadius, 
    String? borderColor
  ) {
    final text = component.props?['text'] ?? '';
    
    return Padding(
      padding: _parseSpacing(style),
      child: Text(
        text,
        style: _parseTypography(style).copyWith(
          color: const Color(0xFFE5E7EB),
        ),
      ),
    );
  }

  Widget _buildDiv(
    UiComponentModel component, 
    String style, 
    String? borderRadius, 
    String? borderColor,
    Function(Map<String, dynamic>)? onSubmitted
  ) {
    // Parse Tailwind classes for sizing, background, and border radius
    final size = _parseSize(style);
    final backgroundDecoration = _parseTailwindBackground(style);
    final borderRadiusValue = _parseTailwindBorderRadius(style);
    
    // If no children, create a simple container with the parsed styles
    if (component.children == null || component.children!.isEmpty) {
      return Container(
        width: size.width,
        height: size.height,
        margin: _parseSpacing(style),
        decoration: backgroundDecoration.copyWith(
          borderRadius: borderRadiusValue,
        ),
      );
    }
    
    // If has children, use GlassmorphismCard
    return GlassmorphismCard(
      padding: _parseSpacing(style),
      margin: _parseSpacing(style),
      borderRadius: borderRadiusValue.topLeft.x,
      borderColor: _parseBorderColor(borderColor),
      backgroundColor: _parseDivBackgroundColor(style),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: component.children!.map((child) => _buildWidget(child, onSubmitted)).toList(),
      ),
    );
  }

  BoxDecoration _parseCanvasDecoration() {
    // First check if canvas styles are defined
    if (payload.canvas != null && payload.canvas!['style'] != null) {
      final canvasStyle = payload.canvas!['style'] as Map<String, dynamic>;
      
      // Handle backgroundColor
      if (canvasStyle['backgroundColor'] != null) {
        final backgroundColor = _parseColorValue(canvasStyle['backgroundColor']);
        if (backgroundColor != null) {
          return BoxDecoration(color: backgroundColor);
        }
      }
      
      // Handle gradient
      if (canvasStyle['gradient'] != null) {
        final gradient = _parseGradientValue(canvasStyle['gradient']);
        if (gradient != null) {
          return BoxDecoration(gradient: gradient);
        }
      }
      
      // Handle className (fallback to background field)
      if (canvasStyle['className'] != null) {
        return _parseBackgroundDecoration(canvasStyle['className']);
      }
    }
    
    // Fallback to background field if canvas is not defined
    return _parseBackgroundDecoration(payload.background?['className'] ?? '');
  }

  BoxDecoration _parseBackgroundDecoration(String className) {
    if (className.contains('bg-gradient-to-r from-purple-400 to-pink-500')) {
      return const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFFA78BFA),
            Color(0xFFEC4899),
          ],
        ),
      );
    } else if (className.contains('bg-gray-100')) {
      return const BoxDecoration(
        color: Color(0xFF1A1D2E),
      );
    } else if (className.contains('bg-slate-200')) {
      return const BoxDecoration(
        color: Color(0xFF1A1D2E),
      );
    }
    return const BoxDecoration(
      color: Color(0xFF0D0F1A),
    );
  }

  EdgeInsets _parseSpacing(String className) {
    if (className.contains('p-6')) {
      return const EdgeInsets.all(24.0);
    } else if (className.contains('m-4')) {
      return const EdgeInsets.all(16.0);
    } else if (className.contains('mb-4')) {
      return const EdgeInsets.only(bottom: 16.0);
    }
    return const EdgeInsets.all(16.0);
  }

  TextStyle _parseTypography(String className) {
    if (className.contains('text-2xl')) {
      return const TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold);
    } else if (className.contains('text-xl')) {
      return const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600);
    } else if (className.contains('font-bold')) {
      return const TextStyle(fontWeight: FontWeight.bold);
    } else if (className.contains('font-semibold')) {
      return const TextStyle(fontWeight: FontWeight.w600);
    }
    return const TextStyle(fontSize: 16.0);
  }

  double _parseBorderRadiusValue(String className) {
    if (className.contains('rounded-lg')) {
      return 16.0;
    } else if (className.contains('rounded-xl')) {
      return 20.0;
    } else if (className.contains('rounded-2xl')) {
      return 24.0;
    } else if (className.contains('rounded-full')) {
      return 100.0;
    }
    return 16.0;
  }

  Color? _parseBorderColor(String? borderColor) {
    if (borderColor == null) return null;
    
    switch (borderColor.toLowerCase()) {
      case 'blue':
        return const Color(0xFF3B82F6);
      case 'green':
        return const Color(0xFF10B981);
      case 'red':
        return const Color(0xFFEF4444);
      case 'purple':
        return const Color(0xFF8B5CF6);
      case 'yellow':
        return const Color(0xFFF59E0B);
      default:
        return null;
    }
  }

  List<Color> _parseButtonColors(String style) {
    if (style.contains('bg-blue-500')) {
      return const [
        Color(0xFF6366F1),
        Color(0xFF8B5CF6),
      ];
    } else if (style.contains('bg-green-500')) {
      return const [
        Color(0xFF10B981),
        Color(0xFF06D6A0),
      ];
    }
    return const [
      Color(0xFF6366F1),
      Color(0xFF8B5CF6),
    ];
  }

  Color _parseDivBackgroundColor(String style) {
    if (style.contains('bg-white')) {
      return const Color(0xFF1E2136).withValues(alpha: 0.9);
    }
    return const Color(0xFF1E2136).withValues(alpha: 0.8);
  }

  // Parse Tailwind sizing classes (w-20, h-20, etc.)
  Size _parseSize(String className) {
    double? width;
    double? height;
    
    final classes = className.split(' ');
    for (final cls in classes) {
      if (cls.startsWith('w-')) {
        final value = int.tryParse(cls.substring(2)) ?? 0;
        width = value * 4.0; // Tailwind uses 4px units
      } else if (cls.startsWith('h-')) {
        final value = int.tryParse(cls.substring(2)) ?? 0;
        height = value * 4.0; // Tailwind uses 4px units
      }
    }
    
    return Size(width ?? double.infinity, height ?? double.infinity);
  }

  // Parse Tailwind background classes (bg-red-500, etc.)
  BoxDecoration _parseTailwindBackground(String className) {
    final classes = className.split(' ');
    
    for (final cls in classes) {
      if (cls.startsWith('bg-')) {
        if (cls.contains('red-500')) {
          return const BoxDecoration(color: Color(0xFFEF4444));
        } else if (cls.contains('blue-500')) {
          return const BoxDecoration(color: Color(0xFF3B82F6));
        } else if (cls.contains('green-500')) {
          return const BoxDecoration(color: Color(0xFF10B981));
        } else if (cls.contains('purple-500')) {
          return const BoxDecoration(color: Color(0xFF8B5CF6));
        } else if (cls.contains('yellow-500')) {
          return const BoxDecoration(color: Color(0xFFF59E0B));
        } else if (cls.contains('pink-500')) {
          return const BoxDecoration(color: Color(0xFFEC4899));
        } else if (cls.contains('gray-500')) {
          return const BoxDecoration(color: Color(0xFF6B7280));
        } else if (cls.contains('white')) {
          return const BoxDecoration(color: Colors.white);
        } else if (cls.contains('black')) {
          return const BoxDecoration(color: Color(0xFF000000));
        }
      }
    }
    
    return const BoxDecoration();
  }

  // Parse Tailwind border radius classes (rounded-full, rounded-lg, etc.)
  BorderRadius _parseTailwindBorderRadius(String className) {
    final classes = className.split(' ');
    
    for (final cls in classes) {
      if (cls.contains('rounded-full')) {
        return BorderRadius.circular(9999.0);
      } else if (cls.contains('rounded-2xl')) {
        return BorderRadius.circular(16.0);
      } else if (cls.contains('rounded-full')) {
        return BorderRadius.circular(9999.0);
      } else if (cls.contains('rounded-xl')) {
        return BorderRadius.circular(12.0);
      } else if (cls.contains('rounded-lg')) {
        return BorderRadius.circular(8.0);
      } else if (cls.contains('rounded-md')) {
        return BorderRadius.circular(6.0);
      } else if (cls.contains('rounded-sm')) {
        return BorderRadius.circular(2.0);
      }
    }
    
    return BorderRadius.zero;
  }

  Color? _parseColorValue(dynamic colorValue) {
    if (colorValue is String) {
      // Handle simple color names
      switch (colorValue.toLowerCase()) {
        case 'red':
          return const Color(0xFFEF4444);
        case 'blue':
          return const Color(0xFF3B82F6);
        case 'green':
          return const Color(0xFF10B981);
        case 'purple':
          return const Color(0xFF8B5CF6);
        case 'yellow':
          return const Color(0xFFF59E0B);
        case 'orange':
          return const Color(0xFFF97316);
        case 'pink':
          return const Color(0xFFEC4899);
        case 'gray':
        case 'grey':
          return const Color(0xFF6B7280);
        case 'black':
          return const Color(0xFF000000);
        case 'white':
          return const Color(0xFFFFFFFF);
        case 'dark':
        case 'darkgray':
        case 'darkgrey':
          return const Color(0xFF374151);
        case 'light':
        case 'lightgray':
        case 'lightgrey':
          return const Color(0xFFD1D5DB);
        default:
          // Try to parse as hex color
          if (colorValue.startsWith('#')) {
            try {
              return Color(int.parse(colorValue.replaceFirst('#', '0xFF')));
            } catch (e) {
              return null;
            }
          }
          return null;
      }
    }
    return null;
  }

  LinearGradient? _parseGradientValue(dynamic gradientValue) {
    if (gradientValue is String) {
      // Handle multi-color gradients (e.g., "red blue", "purple pink")
      final colors = gradientValue.toLowerCase().split(' ');
      if (colors.length >= 2) {
        final color1 = _parseColorValue(colors[0]);
        final color2 = _parseColorValue(colors[1]);
        
        if (color1 != null && color2 != null) {
          return LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color1, color2],
          );
        }
      }
      
      // Handle single gradient names
      switch (gradientValue.toLowerCase()) {
        case 'blue':
        case 'blue-gradient':
          return const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
          );
        case 'purple':
        case 'purple-gradient':
          return const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
          );
        case 'green':
        case 'green-gradient':
          return const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF10B981), Color(0xFF047857)],
          );
        case 'red':
        case 'red-gradient':
          return const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
          );
        case 'orange':
        case 'orange-gradient':
          return const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF97316), Color(0xFFEA580C)],
          );
        case 'pink':
        case 'pink-gradient':
          return const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFEC4899), Color(0xFFDB2777)],
          );
        default:
          return null;
      }
    }
    return null;
  }
}

// Animation Widget Classes
class _ShakeAnimation extends StatefulWidget {
  final Widget child;
  
  const _ShakeAnimation({required this.child});
  
  @override
  State<_ShakeAnimation> createState() => _ShakeAnimationState();
}

class _ShakeAnimationState extends State<_ShakeAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.0,
      end: 10.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticIn,
    ));
    
    // Start the animation
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_animation.value, 0),
          child: widget.child,
        );
      },
    );
  }
}

class _FadeAnimation extends StatefulWidget {
  final Widget child;
  
  const _FadeAnimation({required this.child});
  
  @override
  State<_FadeAnimation> createState() => _FadeAnimationState();
}

class _FadeAnimationState extends State<_FadeAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    ));
    
    // Start the animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: widget.child,
    );
  }
}

class _BounceAnimation extends StatefulWidget {
  final Widget child;
  
  const _BounceAnimation({required this.child});
  
  @override
  State<_BounceAnimation> createState() => _BounceAnimationState();
}

class _BounceAnimationState extends State<_BounceAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.bounceInOut,
    ));
    
    // Start the animation
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.scale(
          scale: _animation.value,
          child: widget.child,
        );
      },
    );
  }
}

class _SlideAnimation extends StatefulWidget {
  final Widget child;
  
  const _SlideAnimation({required this.child});
  
  @override
  State<_SlideAnimation> createState() => _SlideAnimationState();
}

class _SlideAnimationState extends State<_SlideAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _animation = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    ));
    
    // Start the animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: widget.child,
    );
  }
}
