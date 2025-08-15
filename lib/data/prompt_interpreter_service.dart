import 'dart:convert';
import '../domain/ui_component_model.dart';
import 'llm_api_service.dart';

enum PromptImplementation { mock, llm }

class PromptInterpreterService {
  final LlmApiService _llmApiService = LlmApiService();

  // Mock implementation for testing and fallback
  static const Map<String, String> _promptToJsonMap = {
    'Create a login form with username and password fields.': '''
{
  "canvas": {
    "style": {
      "className": "bg-gray-100"
    }
  },
  "background": null,
  "components": [
    {
      "type": "form",
      "style": { "className": "p-6 m-4 rounded-lg shadow-xl" },
      "children": [
        { "type": "h1", "props": { "text": "Login" }, "style": { "className": "text-2xl font-bold mb-4" } },
        { "type": "text-input", "props": { "placeholder": "Username", "name": "username" }, "style": { "className": "mb-4" } },
        { "type": "text-input", "props": { "placeholder": "Password", "name": "password" }, "style": { "className": "mb-4" } },
        { "type": "button", "props": { "text": "Login", "type": "submit" }, "style": { "className": "bg-blue-500 hover:bg-blue-700" } }
      ]
    }
  ]
}''',
    'Show a card with a heading and a button.': '''
{
  "canvas": {
    "style": {
      "className": "bg-slate-200"
    }
  },
  "background": null,
  "components": [
    {
      "type": "div",
      "style": { "className": "p-6 m-4 rounded-lg shadow-xl bg-white" },
      "children": [
        { "type": "h1", "props": { "text": "Welcome to the App" }, "style": { "className": "text-xl font-semibold mb-4" } },
        { "type": "p", "props": { "text": "This is a sample card component." }, "style": { "className": "mb-6" } },
        { "type": "button", "props": { "text": "Get Started" }, "style": { "className": "bg-green-500 hover:bg-green-700" } }
      ]
    }
  ]
}''',
    'Change the background to a linear gradient.': '''
{
  "canvas": {
    "style": {
      "className": "bg-gradient-to-r from-purple-400 to-pink-500"
    }
  },
  "background": null,
  "components": null
}''',
    'Make the canvas background red': '''
{
  "canvas": {
    "style": {
      "backgroundColor": "red"
    }
  },
  "background": null,
  "components": null
}''',
    'Apply a blue gradient to the canvas': '''
{
  "canvas": {
    "style": {
      "gradient": "blue"
    }
  },
  "background": null,
  "components": null
}''',
    'Apply a red to blue gradient to the canvas': '''
{
  "canvas": {
    "style": {
      "gradient": "red blue"
    }
  },
  "background": null,
  "components": null
}''',
    'Create a button that bounces when tapped': '''
{
  "canvas": {
    "style": {
      "backgroundColor": "dark"
    }
  },
  "background": null,
  "components": [
    {
      "type": "button",
      "props": {
        "text": "Tap me!",
        "id": "bounce-button"
      },
      "style": {
        "className": "p-6 m-4 rounded-lg shadow-xl"
      },
      "actions": {
        "onTap": {
          "type": "animate",
          "animation": "bounce"
        }
      }
    }
  ]
}''',
    'Make a card that shakes when clicked': '''
{
  "canvas": {
    "style": {
      "backgroundColor": "blue"
    }
  },
  "background": null,
  "components": [
    {
      "type": "div",
      "props": {
        "id": "shake-card"
      },
      "style": {
        "className": "p-6 m-4 rounded-lg shadow-xl bg-white"
      },
      "actions": {
        "onTap": {
          "type": "animate",
          "animation": "shake"
        }
      },
      "children": [
        {
          "type": "h1",
          "props": {
            "text": "Click me to shake!"
          },
          "style": {
            "className": "text-xl font-semibold mb-4"
          }
        }
      ]
    }
  ]
}''',
  };

  // Flag to switch between mock and LLM API
  PromptImplementation _useMockImplementation = PromptImplementation.mock;

  // Method to toggle between implementations
  void toggleImplementation() {
    _useMockImplementation = _useMockImplementation == PromptImplementation.mock
        ? PromptImplementation.llm
        : PromptImplementation.mock;
  }

  // Getter to check current implementation
  PromptImplementation get promptImplementation => _useMockImplementation;

  // Getter to access available mock prompts
  List<String> get availableMockPrompts => _promptToJsonMap.keys.toList();

  Future<UiPayloadModel> getUiPayload(String prompt) async {
    if (_useMockImplementation == PromptImplementation.mock) {
      // Add 500ms delay to simulate loading state for mock data
      await Future.delayed(const Duration(milliseconds: 500));
      return _getMockUiPayload(prompt);
    } else {
      return await _getLlmUiPayload(prompt);
    }
  }

  // Mock implementation
  UiPayloadModel _getMockUiPayload(String prompt) {
    final jsonString = _promptToJsonMap[prompt];

    if (jsonString != null) {
      try {
        final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
        return UiPayloadModel.fromJson(jsonMap);
      } catch (e) {
        // If JSON parsing fails, return empty payload
        return UiPayloadModel.empty();
      }
    }

    // Return empty payload for unmatched prompts
    return UiPayloadModel.empty();
  }

  // LLM API implementation
  Future<UiPayloadModel> _getLlmUiPayload(String prompt) async {
    try {
      final payload = await _llmApiService.generateUiPayload(prompt);
      print('payload => ${payload.toJson()}');
      return payload;
    } catch (e) {
      // Fallback to mock implementation on error
      return _getMockUiPayload(prompt);
    }
  }
}
