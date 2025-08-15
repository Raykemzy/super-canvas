import 'ui_component_model.dart';

sealed class PromptState {
  const PromptState();
}

class PromptInitial extends PromptState {
  const PromptInitial();
}

class PromptLoading extends PromptState {
  const PromptLoading();
}

class PromptSuccess extends PromptState {
  final UiPayloadModel payload;
  
  const PromptSuccess(this.payload);
}

class PromptError extends PromptState {
  final String message;
  
  const PromptError(this.message);
}
