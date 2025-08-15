# Shared Widgets

This folder contains reusable Flutter widgets that follow the design system from `design_1.json`.

## Widgets

### GlowTextField
A reusable text field with glow effects and glassmorphism styling.

**Features:**
- Purple glow effect with customizable intensity
- Glassmorphism background with transparency
- Rounded corners (24px radius)
- Customizable validation
- Support for prefix/suffix icons
- Responsive focus states

**Usage:**
```dart
GlowTextField(
  controller: textController,
  hintText: 'Enter your text here',
  onSubmitted: (value) => print(value),
  validator: (value) => value?.isEmpty == true ? 'Required' : null,
)
```

### GradientButton
A reusable button with gradient backgrounds and glow effects.

**Features:**
- Customizable gradient colors
- Glow effects with customizable intensity
- Loading state support
- Outlined variant option
- Customizable size and padding
- Icon support

**Usage:**
```dart
GradientButton(
  text: 'Click Me',
  onPressed: () => print('Button pressed'),
  colors: [Colors.blue, Colors.purple],
  width: double.infinity,
  isLoading: false,
)
```

### GlassmorphismCard
A reusable card with glassmorphism effects and backdrop blur.

**Features:**
- Glassmorphism background with transparency
- Backdrop blur effect
- Customizable borders and shadows
- Flexible sizing options
- Rounded corners

**Usage:**
```dart
GlassmorphismCard(
  padding: EdgeInsets.all(16),
  borderRadius: 16,
  child: Text('Content here'),
)
```

## Design System Integration

All widgets use the color palette and styling from `design_1.json`:
- Primary colors: `#6366F1`, `#8B5CF6`, `#A855F7`
- Background colors: `#0D0F1A`, `#1A1D2E`, `#1E2136`
- Text colors: `#FFFFFF`, `#E5E7EB`, `#9CA3AF`
- Border colors: `rgba(139, 92, 246, 0.2)`
- Glow effects with customizable alpha values

## Benefits

- **Consistency**: All widgets follow the same design language
- **Reusability**: Easy to use across different screens
- **Maintainability**: Centralized styling and behavior
- **Customization**: Flexible parameters for different use cases
- **Performance**: Optimized rendering with proper Flutter patterns
