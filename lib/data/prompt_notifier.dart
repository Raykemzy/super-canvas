import 'package:flutter/services.dart';
import 'package:mobile_ui_playground/data/prompt_interpreter_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/prompt_state.dart';

part 'prompt_notifier.g.dart';

@riverpod
class PromptNotifier extends _$PromptNotifier {
  late final PromptInterpreterService _promptService;

  @override
  PromptState build() {
    _promptService = PromptInterpreterService();
    return const PromptInitial();
  }

  Future<void> generatePrompt(String prompt) async {
    if (prompt.trim().isEmpty) return;

    // Set loading state
    state = const PromptLoading();

    try {
      // Get the UI payload from the LLM API
      final payload = await _promptService.getUiPayload(prompt);

      // Check if we got a valid payload
      if (payload.components?.isNotEmpty ??
          false || payload.canvas?['style']?['className'] != 'bg-white') {
        state = PromptSuccess(payload);
      } else {
        // If no components and default background, treat as error
        state = const PromptError(
          'No matching prompt found. Try a different prompt.',
        );
      }
    } catch (e) {
      state = PromptError('Failed to generate UI: ${e.toString()}');
    }
  }

  void reset() => state = const PromptInitial();

  void setError(String message) => state = PromptError(message);

  // Add methods to access PromptInterpreterService
  PromptImplementation get promptImplementation =>
      _promptService.promptImplementation;

  void toggleImplementation(VoidCallback onToggle) {
    _promptService.toggleImplementation();
    onToggle();
    state = const PromptInitial();
  }

  // Getter to access available mock prompts
  List<String> get availableMockPrompts => _promptService.availableMockPrompts;
}
