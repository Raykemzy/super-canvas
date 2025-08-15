import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'prompt_interpreter_service.dart';

part 'providers.g.dart';

@riverpod
PromptInterpreterService promptService(Ref ref) {
  return PromptInterpreterService();
}
