# Mobile UI Playground

A cutting-edge Flutter application that demonstrates LLM-driven UI generation with modern design patterns, glassmorphism effects, and interactive animations. The app allows users to create UI components using natural language prompts, which are then interpreted by an LLM (Gemini) and rendered as interactive Flutter widgets.

## 🚀 Features

- **LLM-Powered UI Generation**: Create UI components using natural language
- **Modern Design System**: Glassmorphism, gradients, and smooth animations
- **Interactive Components**: Buttons, forms, cards with tap animations
- **Real-time Updates**: Immediate visual feedback and state management
- **Responsive Design**: Adaptive layouts for different screen sizes
- **Mock Mode**: Test functionality without LLM API calls

## 🛠️ Prerequisites

- **Flutter SDK**: ^3.8.1 or higher
- **Dart SDK**: Compatible with Flutter version
- **Android Studio / VS Code**: For development
- **Git**: For version control
- **Gemini API Key**: For LLM functionality (optional, mock mode available)

## 📦 Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd mobile_ui_playground
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Environment Setup**
   ```bash
   # Copy the example environment file
   cp env.example .env
   
   # Edit .env and add your Gemini API key (optional)
   GEMINI_API_KEY=your_api_key_here
   ```

4. **Generate code**
   ```bash
   # Generate JSON serialization and Riverpod code
   flutter packages pub run build_runner build
   ```

## 🔧 Configuration

### Environment Variables

Create a `.env` file in the root directory:

```env
# Required for LLM functionality
GEMINI_API_KEY=your_gemini_api_key_here

# Optional: Customize API endpoints
LLM_API_BASE_URL=https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent
```

### API Key Setup

1. Visit [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Create a new API key
3. Add it to your `.env` file

## 🏃‍♂️ Running the App

### Development Mode

```bash
# Run in debug mode
flutter run

# Run on specific device
flutter run -d <device-id>

# Run with hot reload
flutter run --hot
```

### Production Build

```bash
# Android APK
flutter build apk --release

# iOS (requires macOS and Xcode)
flutter build ios --release

# Web
flutter build web --release
```

## 🧪 Testing

### Unit Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/prompt_interpreter_service_test.dart

# Run tests with coverage
flutter test --coverage
```

### Widget Tests

```bash
# Run widget tests
flutter test test/widget_test.dart
```

### Integration Tests

```bash
# Run integration tests (if configured)
flutter test integration_test/
```

### Test Structure

The app includes comprehensive tests for:
- **Prompt Interpreter Service**: Mock prompt handling and LLM responses
- **UI Components**: Widget rendering and interactions
- **State Management**: Riverpod state changes and updates
- **Animation System**: Custom animation controllers and effects

## 🏗️ Project Structure

```
lib/
├── core/
│   └── design_systems/          # Design tokens and system files
├── data/
│   ├── llm_api_service.dart     # Gemini API integration
│   ├── prompt_interpreter_service.dart  # Prompt processing
│   ├── prompt_notifier.dart     # State management
│   └── providers.dart           # Riverpod providers
├── domain/
│   ├── prompt_state.dart        # State models
│   └── ui_component_model.dart  # UI component models
├── presentation/
│   ├── home_page.dart           # Main app screen
│   ├── ui_renderer.dart         # Component rendering engine
│   ├── tailwind_converter.dart  # Style parsing utilities
│   ├── widgets/                 # Reusable UI components
│   └── shared_widgets/          # Common design system widgets
└── main.dart                    # App entry point
```

## 🎨 Design System

The app uses a comprehensive design system defined in `lib/core/design_systems/design_1.json`:

- **Color Palette**: Dark theme with purple/blue accents
- **Typography**: SF Pro Display with consistent sizing
- **Spacing**: 4px grid system
- **Shadows**: Glow effects and elevation
- **Components**: Glassmorphism cards, gradient buttons, glow text fields

## 🔌 LLM Integration

### Prompt Examples

The app supports various natural language prompts:

```
"Create a login form with username and password fields"
"Show a card with a heading and a button"
"Make the canvas background dark gray"
"Apply a blue green gradient to the canvas"
"Create a form with shake animation"
"Make a button that bounces when tapped"
```

### Response Format

LLM responses are structured JSON with:
- **Canvas**: Background styling and theme
- **Components**: UI elements with props, styles, and actions
- **Actions**: Interactive behaviors (onTap animations)

## 🚀 Development Workflow

### Adding New Components

1. **Define in domain model** (`ui_component_model.dart`)
2. **Add to UI renderer** (`ui_renderer.dart`)
3. **Create widget** (`widgets/` or `shared_widgets/`)
4. **Add tests** (`test/` directory)
5. **Update LLM prompt** (`llm_api_service.dart`)

### Adding New Animations

1. **Create animation widget** (see `_ShakeAnimation`, `_BounceAnimation`)
2. **Add to renderer** (`_wrapWithAnimation` method)
3. **Update LLM schema** (animation types)
4. **Test with mock prompts**

### State Management

The app uses Riverpod for state management:
- **PromptNotifier**: Manages prompt generation and UI state
- **Providers**: Dependency injection and service access
- **State Classes**: Sealed classes for type-safe state handling

## 🐛 Debugging

### Common Issues

1. **API Key Missing**
   ```
   Gemini API key not configured. Please set GEMINI_API_KEY in your .env file.
   ```
   **Solution**: Add your API key to `.env` file

2. **Build Runner Issues**
   ```
   Error: Could not find generator
   ```
   **Solution**: Run `flutter packages pub run build_runner build`

3. **Animation Not Working**
   - Check if component has `actions` defined
   - Verify `onAction` callback is passed to `UiRenderer`
   - Check component state updates in `_handleComponentAction`

### Debug Mode

Enable debug logging:
```dart
if (kDebugMode) {
  print('Debug information here');
}
```

## 📱 Platform Support

- **Android**: API 21+ (Android 5.0+)
- **iOS**: iOS 12.0+
- **Web**: Modern browsers with Flutter web support
- **Desktop**: Windows, macOS, Linux (experimental)

## 🔒 Security

- API keys are stored in `.env` file (not committed to version control)
- HTTPS-only API calls
- Input validation and sanitization
- Error handling without exposing sensitive information

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Ensure all tests pass
6. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For issues and questions:
1. Check the existing issues
2. Review the test files for usage examples
3. Check the mock prompts for expected behavior
4. Enable debug logging for detailed information

## 🎯 Next Steps

- [ ] Add more component types
- [ ] Implement advanced animations
- [ ] Add theme switching
- [ ] Implement component composition
- [ ] Add export/import functionality
- [ ] Create component library
- [ ] Add accessibility features

---

**Happy coding! 🚀✨**
