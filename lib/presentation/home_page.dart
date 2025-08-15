import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_ui_playground/data/prompt_interpreter_service.dart';
import '../data/prompt_notifier.dart';
import '../domain/prompt_state.dart';
import 'ui_renderer.dart';
import 'shared_widgets/index.dart';
import 'widgets/index.dart';
import 'tailwind_converter.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final TextEditingController _promptController = TextEditingController();

  bool initialSwitchValue = false;

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  void _handlePromptSubmission(String prompt) {
    // Use the notifier to generate the prompt
    ref.read(promptNotifierProvider.notifier).generatePrompt(prompt);

    _promptController.clear();
  }

  void _handleFormSubmission(Map<String, dynamic> formData) {
    // Handle form submission - for now just show a snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Form submitted successfully!'),
        backgroundColor: const Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
      ),
    );
  }

  void _handleRetry() {
    // Reset the state and try again
    ref.read(promptNotifierProvider.notifier).reset();
  }

  void _handleChipTap(String promptText) {
    _promptController.text = promptText;
    _handlePromptSubmission(promptText);
  }

  @override
  Widget build(BuildContext context) {
    final promptState = ref.watch(promptNotifierProvider);
    final promptImplementation = ref
        .watch(promptNotifierProvider.notifier)
        .promptImplementation;

    // Get canvas decoration from the current state
    BoxDecoration canvasDecoration = const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF0D0F1A), Color(0xFF1A1D2E)],
      ),
    );

    // Apply canvas styles if available
    if (promptState is PromptSuccess && promptState.payload.canvas != null) {
      final canvasStyle = promptState.payload.canvas!['style'];
      if (kDebugMode) {
        print('canvasStyle => $canvasStyle');
      }
      if (canvasStyle != null) {
        final className = canvasStyle['className'] as String?;
        final backgroundColor = canvasStyle['backgroundColor'] as String?;
        final gradient = canvasStyle['gradient'] as String?;

        if (className != null && className.isNotEmpty) {
          canvasDecoration = TailwindConverter.parseBackground(className);
        } else if (backgroundColor != null && backgroundColor.isNotEmpty) {
          if (kDebugMode) {
            print('backgroundColor => $backgroundColor');
          }
          canvasDecoration = BoxDecoration(
            color: TailwindConverter.parseBackground(backgroundColor).color,
          );

          if (kDebugMode) {
            print('canvasDecoration => ${canvasDecoration.color}');
          }
        } else if (gradient != null && gradient.isNotEmpty) {
          final gradientObj = TailwindConverter.parseBackground(
            gradient,
          ).gradient;
          if (gradientObj != null) {
            canvasDecoration = BoxDecoration(gradient: gradientObj);
          }
        }
      }
    }

    return Scaffold(
      body: Container(
        decoration: canvasDecoration,
        child: Stack(
          children: [
            // Center content - show different content based on state
            Center(child: _buildContentForState(promptState)),

            // Reset button at top right
            if (promptState is PromptSuccess)
              Positioned(
                top: 50,
                right: 24,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: GradientButton(
                    text: 'Reset',
                    onPressed: () {
                      ref.read(promptNotifierProvider.notifier).reset();
                    },
                    colors: const [Color(0xFF10B981), Color(0xFF06D6A0)],
                    borderRadius: 20,
                  ),
                ),
              ),

            // Input section at the bottom (always visible)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      const Color(0xFF0D0F1A).withValues(alpha: 0.8),
                      const Color(0xFF0D0F1A),
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    // Implementation toggle
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF1E2136,
                            ).withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(
                                0xFF8B5CF6,
                              ).withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Mock',
                                style: TextStyle(
                                  color: switch (promptImplementation) {
                                    PromptImplementation.mock => const Color(
                                      0xFF8B5CF6,
                                    ),
                                    PromptImplementation.llm => const Color(
                                      0xFF9CA3AF,
                                    ),
                                  },
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Switch(
                                value: initialSwitchValue,
                                onChanged: promptState is PromptLoading
                                    ? null
                                    : (value) {
                                        final notifier = ref.read(
                                          promptNotifierProvider.notifier,
                                        );
                                        notifier.toggleImplementation(() {
                                          initialSwitchValue =
                                              !initialSwitchValue;
                                        });
                                        setState(() {});
                                      },
                                activeColor: const Color(0xFF8B5CF6),
                                activeTrackColor: const Color(
                                  0xFF8B5CF6,
                                ).withValues(alpha: 0.3),
                                inactiveThumbColor: const Color(0xFF9CA3AF),
                                inactiveTrackColor: const Color(0xFF374151),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'LLM',
                                style: TextStyle(
                                  color: switch (promptImplementation) {
                                    PromptImplementation.mock => const Color(
                                      0xFF8B5CF6,
                                    ),
                                    PromptImplementation.llm => const Color(
                                      0xFF9CA3AF,
                                    ),
                                  },
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Glow text field using reusable widget
                    GlowTextField(
                      controller: _promptController,
                      hintText:
                          'Enter a prompt (e.g., "Create a login form...")',
                      onSubmitted: promptState is PromptLoading
                          ? null
                          : _handlePromptSubmission,
                      enabled: promptState is! PromptLoading,
                      suffixIcon: GradientButton(
                        text: promptState is PromptLoading
                            ? 'Building...'
                            : 'Build',
                        onPressed: promptState is PromptLoading
                            ? null
                            : () => _handlePromptSubmission(
                                _promptController.text,
                              ),
                        colors: const [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                        isLoading: promptState is PromptLoading,
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentForState(PromptState state) {
    return switch (state) {
      PromptInitial() => _buildInitialContent(),
      PromptLoading() => const LoadingIndicator(
        message: 'Building your UI...',
        size: 50,
      ),
      PromptSuccess(payload: final payload) => _buildSuccessContent(payload),
      PromptError(message: final message) => ErrorDisplay(
        message: message,
        onRetry: _handleRetry,
      ),
    };
  }

  Widget _buildInitialContent() {
    final promptImplementation = ref
        .watch(promptNotifierProvider.notifier)
        .promptImplementation;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Main gradient text
        GradientText(
          text: 'Get creative!',
          style: const TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF8B5CF6), Color(0xFFEC4899), Color(0xFFF59E0B)],
          ),
        ),

        const SizedBox(height: 20),

        // Dynamic floating chips based on mode
        FloatingChipsContainer(
          chipTexts: promptImplementation == PromptImplementation.mock
              ? ref.watch(promptNotifierProvider.notifier).availableMockPrompts
              : [
                  'Create a login form',
                  'Show a card with a button',
                  'Make the canvas background dark gray',
                  'Apply a blue green gradient to the canvas',
                  'Create a form with shake animation',
                ],
          onTapCallbacks: promptImplementation == PromptImplementation.mock
              ? ref
                    .watch(promptNotifierProvider.notifier)
                    .availableMockPrompts
                    .map(
                      (prompt) =>
                          () => _handleChipTap(prompt),
                    )
                    .toList()
              : [
                  () => _handleChipTap('Create a login form'),
                  () => _handleChipTap('Show a card with a button'),
                  () => _handleChipTap('Make the canvas background dark gray'),
                  () => _handleChipTap(
                    'Apply a blue green gradient to the canvas',
                  ),
                  () => _handleChipTap('Create a form with shake animation'),
                ],
        ),
      ],
    );
  }

  Widget _buildSuccessContent(dynamic payload) {
    return _UiPageContent(payload: payload, onSubmitted: _handleFormSubmission);
  }
}

class _UiPageContent extends StatefulWidget {
  final dynamic payload;
  final Function(Map<String, dynamic>)? onSubmitted;

  const _UiPageContent({required this.payload, this.onSubmitted});

  @override
  State<_UiPageContent> createState() => _UiPageContentState();
}

class _UiPageContentState extends State<_UiPageContent> {
  // State map to hold interactive state for each component
  final Map<String, dynamic> _componentState = {};

  void _handleComponentAction(String componentId, Map<String, dynamic> action) {
    if (kDebugMode) {
      print('Component action received:');
      print('  Component ID: $componentId');
      print('  Action: $action');
      print('  Current component state: $_componentState');
    }
    
    setState(() {
      // Update the component state based on the action
      if (action['type'] == 'animate') {
        _componentState[componentId] = {
          'animation': action['animation'],
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        };
        if (kDebugMode) {
          print('Updated component state for $componentId: ${_componentState[componentId]}');
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Rendered UI content
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              child: SingleChildScrollView(
                child: UiRenderer(
                  payload: widget.payload,
                  onSubmitted: widget.onSubmitted,
                  onAction: _handleComponentAction,
                  componentState: _componentState,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
