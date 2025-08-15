import 'package:flutter/material.dart';

class TailwindConverter {
  static Color _parseColor(String colorClass) {
    if (colorClass.startsWith('bg-')) {
      colorClass = colorClass.substring(3);
    }
    
    // Handle simple color names first
    switch (colorClass.toLowerCase()) {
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
        return Colors.white;
      case 'dark':
      case 'darkgray':
      case 'darkgrey':
        return const Color(0xFF374151);
      case 'light':
      case 'lightgray':
      case 'lightgrey':
        return const Color(0xFFD1D5DB);
    }
    
    // Handle Tailwind-style classes
    switch (colorClass) {
      case 'gray-100':
        return const Color(0xFFF3F4F6);
      case 'gray-200':
        return const Color(0xFFE5E7EB);
      case 'slate-200':
        return const Color(0xFFE2E8F0);
      case 'blue-500':
        return const Color(0xFF3B82F6);
      case 'blue-700':
        return const Color(0xFF1D4ED8);
      case 'green-500':
        return const Color(0xFF10B981);
      case 'green-700':
        return const Color(0xFF047857);
      case 'purple-400':
        return const Color(0xFFA78BFA);
      case 'pink-500':
        return const Color(0xFFEC4899);
      default:
        return Colors.transparent;
    }
  }

  static Color _parseDesignSystemColor(String colorClass) {
    switch (colorClass) {
      case 'primary-bg':
        return const Color(0xFF0D0F1A);
      case 'secondary-bg':
        return const Color(0xFF1A1D2E);
      case 'card-bg':
        return const Color(0xFF1E2136);
      case 'accent-primary':
        return const Color(0xFF6366F1);
      case 'accent-secondary':
        return const Color(0xFF8B5CF6);
      case 'accent-tertiary':
        return const Color(0xFFA855F7);
      case 'interactive-primary':
        return const Color(0xFF10B981);
      case 'interactive-secondary':
        return const Color(0xFF06D6A0);
      case 'text-primary':
        return const Color(0xFFFFFFFF);
      case 'text-secondary':
        return const Color(0xFFE5E7EB);
      case 'text-muted':
        return const Color(0xFF9CA3AF);
      case 'border-default':
        return const Color(0x338B5CF6);
      case 'border-active':
        return const Color(0x998B5CF6);
      default:
        return Colors.transparent;
    }
  }

  static EdgeInsets _parseSpacing(String spacingClass) {
    if (spacingClass.startsWith('p-')) {
      final value = int.tryParse(spacingClass.substring(2)) ?? 0;
      return EdgeInsets.all(value * 4.0);
    }
    
    if (spacingClass.startsWith('m-')) {
      final value = int.tryParse(spacingClass.substring(2)) ?? 0;
      return EdgeInsets.all(value * 4.0);
    }
    
    if (spacingClass.startsWith('mb-')) {
      final value = int.tryParse(spacingClass.substring(3)) ?? 0;
      return EdgeInsets.only(bottom: value * 4.0);
    }
    
    return EdgeInsets.zero;
  }

  static EdgeInsets _parseDesignSystemSpacing(String spacingClass) {
    switch (spacingClass) {
      case 'xs':
        return const EdgeInsets.all(4.0);
      case 'sm':
        return const EdgeInsets.all(8.0);
      case 'md':
        return const EdgeInsets.all(16.0);
      case 'lg':
        return const EdgeInsets.all(24.0);
      case 'xl':
        return const EdgeInsets.all(32.0);
      case '2xl':
        return const EdgeInsets.all(40.0);
      case '3xl':
        return const EdgeInsets.all(48.0);
      case '4xl':
        return const EdgeInsets.all(64.0);
      default:
        return EdgeInsets.zero;
    }
  }

  static TextStyle _parseTypography(String typographyClass) {
    double fontSize = 16.0;
    FontWeight fontWeight = FontWeight.normal;
    
    if (typographyClass.contains('text-')) {
      if (typographyClass.contains('text-2xl')) {
        fontSize = 24.0;
      } else if (typographyClass.contains('text-xl')) {
        fontSize = 20.0;
      }
    }
    
    if (typographyClass.contains('font-bold')) {
      fontWeight = FontWeight.bold;
    } else if (typographyClass.contains('font-semibold')) {
      fontWeight = FontWeight.w600;
    }
    
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

  static TextStyle _parseDesignSystemTypography(String typographyClass) {
    double fontSize = 16.0;
    FontWeight fontWeight = FontWeight.normal;
    
    switch (typographyClass) {
      case 'xs':
        fontSize = 12.0;
        break;
      case 'sm':
        fontSize = 14.0;
        break;
      case 'base':
        fontSize = 16.0;
        break;
      case 'lg':
        fontSize = 18.0;
        break;
      case 'xl':
        fontSize = 20.0;
        break;
      case '2xl':
        fontSize = 24.0;
        fontWeight = FontWeight.bold;
        break;
      case '3xl':
        fontSize = 30.0;
        fontWeight = FontWeight.bold;
        break;
      case '4xl':
        fontSize = 36.0;
        fontWeight = FontWeight.bold;
        break;
      case '5xl':
        fontSize = 48.0;
        fontWeight = FontWeight.bold;
        break;
    }
    
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: const Color(0xFFFFFFFF),
    );
  }

  static BorderRadius _parseBorderRadius(String radiusClass) {
    if (radiusClass.contains('rounded-lg')) {
      return BorderRadius.circular(8.0);
    }
    return BorderRadius.zero;
  }

  static BorderRadius _parseDesignSystemBorderRadius(String radiusClass) {
    switch (radiusClass) {
      case 'sm':
        return BorderRadius.circular(8.0);
      case 'md':
        return BorderRadius.circular(12.0);
      case 'lg':
        return BorderRadius.circular(16.0);
      case 'xl':
        return BorderRadius.circular(20.0);
      case '2xl':
        return BorderRadius.circular(24.0);
      case 'full':
        return BorderRadius.circular(9999.0);
      default:
        return BorderRadius.circular(16.0);
    }
  }

  static BoxShadow _parseShadow(String shadowClass) {
    if (shadowClass.contains('shadow-xl')) {
      return BoxShadow(
        color: Colors.black.withValues(alpha: 0.25),
        blurRadius: 20.0,
        offset: const Offset(0, 10),
      );
    }
    return const BoxShadow();
  }

  static List<BoxShadow> _parseDesignSystemShadows(String shadowClass) {
    switch (shadowClass) {
      case 'glow-primary':
        return [
          BoxShadow(
            color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
            blurRadius: 20.0,
            spreadRadius: 0,
          )
        ];
      case 'glow-secondary':
        return [
          BoxShadow(
            color: const Color(0xFF6366F1).withValues(alpha: 0.25),
            blurRadius: 15.0,
            spreadRadius: 0,
          )
        ];
      case 'glow-interactive':
        return [
          BoxShadow(
            color: const Color(0xFF10B981).withValues(alpha: 0.4),
            blurRadius: 25.0,
            spreadRadius: 0,
          )
        ];
      case 'elevation-lg':
        return [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 16.0,
            offset: const Offset(0, 8),
          )
        ];
      case 'elevation-xl':
        return [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 24.0,
            offset: const Offset(0, 12),
          )
        ];
      default:
        return [];
    }
  }

  static LinearGradient? _parseGradient(String gradientClass) {
    // Handle multi-color gradients (e.g., "red blue", "purple pink")
    final colors = gradientClass.toLowerCase().split(' ');
    if (colors.length >= 2) {
      final color1 = _parseColor(colors[0]);
      final color2 = _parseColor(colors[1]);
      
      if (color1 != Colors.transparent && color2 != Colors.transparent) {
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color1, color2],
        );
      }
    }
    
    // Handle single gradient names
    switch (gradientClass.toLowerCase()) {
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
    }
    
    // Handle complex Tailwind-style gradients
    if (gradientClass.contains('bg-gradient-to-r from-purple-400 to-pink-500')) {
      return const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFA78BFA),
          Color(0xFFEC4899),
        ],
      );
    }
    return null;
  }

  static LinearGradient? _parseDesignSystemGradient(String gradientClass) {
    switch (gradientClass) {
      case 'accent-gradient':
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF6366F1),
            Color(0xFF8B5CF6),
            Color(0xFFA855F7),
          ],
        );
      case 'interactive-gradient':
        return const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF10B981),
            Color(0xFF06D6A0),
          ],
        );
      case 'background-gradient':
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0D0F1A),
            Color(0xFF1A1D2E),
          ],
        );
      default:
        return null;
    }
  }

  static BoxDecoration parseBackground(String className) {
    final classes = className.split(' ');
    Color? backgroundColor;
    LinearGradient? gradient;
    
    for (final cls in classes) {
      if (cls.startsWith('bg-')) {
        if (cls.contains('gradient')) {
          gradient = _parseGradient(className);
        } else {
          backgroundColor = _parseColor(cls);
        }
      }
    }
    
    // If no bg- classes found, try to parse the className directly as a color
    if (backgroundColor == null && gradient == null) {
      backgroundColor = _parseColor(className);
      if (backgroundColor == Colors.transparent) {
        // Try parsing as a gradient
        gradient = _parseGradient(className);
      }
    }
    
    return BoxDecoration(
      color: gradient != null ? null : backgroundColor,
      gradient: gradient,
    );
  }

  static BoxDecoration parseDesignSystemBackground(String className) {
    final classes = className.split(' ');
    Color? backgroundColor;
    LinearGradient? gradient;
    
    for (final cls in classes) {
      if (cls.startsWith('bg-')) {
        if (cls.contains('gradient')) {
          gradient = _parseDesignSystemGradient(cls);
        } else {
          backgroundColor = _parseDesignSystemColor(cls);
        }
      }
    }
    
    return BoxDecoration(
      color: gradient != null ? null : backgroundColor,
      gradient: gradient,
    );
  }

  static EdgeInsets parseSpacing(String className) {
    final classes = className.split(' ');
    EdgeInsets spacing = EdgeInsets.zero;
    
    for (final cls in classes) {
      if (cls.startsWith('p-') || cls.startsWith('m-') || cls.startsWith('mb-')) {
        spacing = _parseSpacing(cls);
        break;
      }
    }
    
    return spacing;
  }

  static EdgeInsets parseDesignSystemSpacing(String className) {
    final classes = className.split(' ');
    
    for (final cls in classes) {
      if (cls == 'xs' || cls == 'sm' || cls == 'md' || cls == 'lg' || cls == 'xl' || cls == '2xl' || cls == '3xl' || cls == '4xl') {
        return _parseDesignSystemSpacing(cls);
      }
    }
    
    return const EdgeInsets.all(16.0);
  }

  static TextStyle parseTypography(String className) {
    final classes = className.split(' ');
    TextStyle style = const TextStyle();
    
    for (final cls in classes) {
      if (cls.startsWith('text-') || cls.startsWith('font-')) {
        style = _parseTypography(cls);
        break;
      }
    }
    
    return style;
  }

  static TextStyle parseDesignSystemTypography(String className) {
    final classes = className.split(' ');
    
    for (final cls in classes) {
      if (cls == 'xs' || cls == 'sm' || cls == 'base' || cls == 'lg' || cls == 'xl' || cls == '2xl' || cls == '3xl' || cls == '4xl' || cls == '5xl') {
        return _parseDesignSystemTypography(cls);
      }
    }
    
    return const TextStyle(
      fontSize: 16.0,
      color: Color(0xFFFFFFFF),
    );
  }

  static BorderRadius parseBorderRadius(String className) {
    final classes = className.split(' ');
    
    for (final cls in classes) {
      if (cls.startsWith('rounded-')) {
        return _parseBorderRadius(cls);
      }
    }
    
    return BorderRadius.zero;
  }

  static BorderRadius parseDesignSystemBorderRadius(String className) {
    final classes = className.split(' ');
    
    for (final cls in classes) {
      if (cls == 'sm' || cls == 'md' || cls == 'lg' || cls == 'xl' || cls == '2xl' || cls == 'full') {
        return _parseDesignSystemBorderRadius(cls);
      }
    }
    
    return BorderRadius.circular(16.0);
  }

  static List<BoxShadow> parseShadows(String className) {
    final classes = className.split(' ');
    List<BoxShadow> shadows = [];
    
    for (final cls in classes) {
      if (cls.startsWith('shadow-')) {
        shadows.add(_parseShadow(cls));
      }
    }
    
    return shadows;
  }

  static List<BoxShadow> parseDesignSystemShadows(String className) {
    final classes = className.split(' ');
    
    for (final cls in classes) {
      if (cls == 'glow-primary' || cls == 'glow-secondary' || cls == 'glow-interactive' || cls == 'elevation-lg' || cls == 'elevation-xl') {
        return _parseDesignSystemShadows(cls);
      }
    }
    
    return [];
  }
}
