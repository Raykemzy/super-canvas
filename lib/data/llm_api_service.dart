import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../domain/ui_component_model.dart';

class LlmApiService {
  static const String _baseUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent';

  Future<UiPayloadModel> generateUiPayload(String prompt) async {
    // Get API key from environment variables
    final apiKey = dotenv.env['GEMINI_API_KEY'];

    // Check if API key is configured
    if (apiKey == null || apiKey.isEmpty) {
      throw Exception(
        'Gemini API key not configured. Please set GEMINI_API_KEY in your .env file.',
      );
    }

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl?key=$apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': _buildPromptText(prompt)},
              ],
            },
          ],
          'generationConfig': {
            'responseMimeType': 'application/json',
            'responseSchema': {
              'type': 'OBJECT',
              'properties': {
                'canvas': {
                  'type': 'OBJECT',
                  'properties': {
                    'style': {
                      'type': 'OBJECT',
                      'properties': {
                        'className': {'type': 'STRING'},
                        'backgroundColor': {'type': 'STRING'},
                        'gradient': {'type': 'STRING'},
                      },
                    },
                  },
                },
                'background': {
                  'type': 'OBJECT',
                  'properties': {
                    'className': {'type': 'STRING'},
                  },
                },
                'components': {
                  'type': 'ARRAY',
                  'items': {
                    'type': 'OBJECT',
                    'properties': {
                      'type': {'type': 'STRING'},
                      'props': {
                        'type': 'OBJECT',
                        'properties': {
                          'text': {'type': 'STRING'},
                          'placeholder': {'type': 'STRING'},
                          'id': {'type': 'STRING'},
                          'name': {'type': 'STRING'},
                        },
                      },
                      'style': {
                        'type': 'OBJECT',
                        'properties': {
                          'className': {'type': 'STRING'},
                          'borderRadius': {'type': 'STRING'},
                          'borderColor': {'type': 'STRING'},
                          'animation': {'type': 'STRING'},
                        },
                      },
                      'actions': {
                        'type': 'OBJECT',
                        'properties': {
                          'onTap': {
                            'type': 'OBJECT',
                            'properties': {
                              'type': {'type': 'STRING'},
                              'animation': {'type': 'STRING'},
                            },
                          },
                        },
                      },
                      'children': {
                        'type': 'ARRAY',
                        'items': {
                          'type': 'OBJECT',
                          'properties': {
                            'type': {'type': 'STRING'},
                            'props': {
                              'type': 'OBJECT',
                              'properties': {
                                'text': {'type': 'STRING'},
                                'placeholder': {'type': 'STRING'},
                                'id': {'type': 'STRING'},
                                'name': {'type': 'STRING'},
                              },
                            },
                            'style': {
                              'type': 'OBJECT',
                              'properties': {
                                'className': {'type': 'STRING'},
                                'borderRadius': {'type': 'STRING'},
                                'borderColor': {'type': 'STRING'},
                                'animation': {'type': 'STRING'},
                              },
                            },
                            'actions': {
                              'type': 'OBJECT',
                              'properties': {
                                'onTap': {
                                  'type': 'OBJECT',
                                  'properties': {
                                    'type': {'type': 'STRING'},
                                    'animation': {'type': 'STRING'},
                                  },
                                },
                              },
                            },
                            'children': {
                              'type': 'ARRAY',
                              'items': {
                                'type': 'OBJECT',
                                'properties': {
                                  'type': {'type': 'STRING'},
                                  'props': {
                                    'type': 'OBJECT',
                                    'properties': {
                                      'text': {'type': 'STRING'},
                                      'placeholder': {'type': 'STRING'},
                                      'id': {'type': 'STRING'},
                                      'name': {'type': 'STRING'},
                                    },
                                  },
                                  'style': {
                                    'type': 'OBJECT',
                                    'properties': {
                                      'className': {'type': 'STRING'},
                                      'borderRadius': {'type': 'STRING'},
                                      'borderColor': {'type': 'STRING'},
                                      'animation': {'type': 'STRING'},
                                    },
                                  },
                                  'actions': {
                                    'type': 'OBJECT',
                                    'properties': {
                                      'onTap': {
                                        'type': 'OBJECT',
                                        'properties': {
                                          'type': {'type': 'STRING'},
                                          'animation': {'type': 'STRING'},
                                        },
                                      },
                                    },
                                  },
                                },
                                'required': ['type'],
                              },
                            },
                          },
                          'required': ['type'],
                        },
                      },
                    },
                    'required': ['type'],
                  },
                },
              },
            },
          },
        }),
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        if (kDebugMode) {
          print('Response data: $responseData');
        }
        final content =
            responseData['candidates'][0]['content']['parts'][0]['text'];
        // Parse the JSON response from Gemini
        final jsonData = jsonDecode(content);
        return UiPayloadModel.fromJson(jsonData);
      } else {
        throw Exception(
          'Failed to generate UI payload: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      // Re-throw the error to be handled by the caller
      throw Exception('LLM API error: ${e.toString()}');
    }
  }

  String _buildPromptText(String userPrompt) {
    return '''
You are a UI generator that creates Flutter-compatible UI structures from natural language prompts.

User prompt: "$userPrompt"

Generate a JSON response that describes the UI structure. You can now modify:

CANVAS PROPERTIES (top-level):
- canvas.style.className: Apply styles to the entire app canvas/Scaffold
- canvas.style.backgroundColor: Set the main background color (use simple color names like "red", "blue", "dark", "light")
- canvas.style.gradient: Apply gradient backgrounds (use simple names like "blue", "purple", "green", "red")

COMPONENT TYPES:
- form: For form containers
- div: For general containers
- button: For buttons
- text-input: For text input fields
- h1: For headings
- p: For paragraphs

COMPONENT STYLING:
- style.className: Tailwind CSS-like classes
- style.borderRadius: Border radius values
- style.borderColor: Border colors
- style.animation: Animation types like "shake", "fade", "bounce"

Use simple color names for canvas backgrounds:
- "red", "blue", "green", "purple", "orange", "pink"
- "dark", "light", "black", "white", "gray"
- "darkgray", "lightgray" for specific shades

Use simple gradient names:
- Single colors: "blue", "purple", "green", "red", "orange", "pink"
- Multi-color gradients: "red blue", "purple pink", "blue green", "orange red"

For canvas modifications, use prompts like:
- "Make the canvas background red"
- "Apply a blue gradient to the canvas"
- "Apply a red to blue gradient to the canvas"
- "Change the entire app theme to dark"
- "Set canvas background to light gray"

For animations, use:
- "Create a button with shake animation"
- "Make the form fade in"
- "Add bounce effect to the card"

For interactive components, use:
- "Create a button that bounces when tapped"
- "Make a card that shakes when clicked"
- "Add a button with onTap animation"
- "Make a button that triggers shake animation on tap"
- "Create an interactive card with bounce effect"

The LLM should return actions like:
{
  "actions": {
    "onTap": {
      "type": "animate",
      "animation": "bounce"
    }
  }
}

Return only valid JSON without markdown formatting.
''';
  }
}
