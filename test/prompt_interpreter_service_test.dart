import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_ui_playground/data/prompt_interpreter_service.dart';

void main() {
  group('PromptInterpreterService', () {
    late PromptInterpreterService service;

    setUp(() {
      service = PromptInterpreterService();
    });

    group('getUiPayload', () {
      test('should return login form payload for login form prompt', () async {
        const prompt = 'Create a login form with username and password fields.';
        
        final result = await service.getUiPayload(prompt);
        
        expect(result.canvas!['style']['className'], equals('bg-gray-100'));
        expect(result.components, hasLength(1));
        expect(result.components!.first.type, equals('form'));
        expect(result.components!.first.children, hasLength(4));
        
        final children = result.components!.first.children!;
        expect(children[0].type, equals('h1'));
        expect(children[0].props!['text'], equals('Login'));
        expect(children[1].type, equals('text-input'));
        expect(children[1].props!['placeholder'], equals('Username'));
        expect(children[2].type, equals('text-input'));
        expect(children[2].props!['placeholder'], equals('Password'));
        expect(children[3].type, equals('button'));
        expect(children[3].props!['text'], equals('Login'));
      });

      test('should return card payload for card prompt', () async {
        const prompt = 'Show a card with a heading and a button.';
        
        final result = await service.getUiPayload(prompt);
        
        expect(result.canvas!['style']['className'], equals('bg-slate-200'));
        expect(result.components, hasLength(1));
        expect(result.components!.first.type, equals('div'));
        expect(result.components!.first.children, hasLength(3));
        
        final children = result.components!.first.children!;
        expect(children[0].type, equals('h1'));
        expect(children[0].props!['text'], equals('Welcome to the App'));
        expect(children[1].type, equals('p'));
        expect(children[1].props!['text'], equals('This is a sample card component.'));
        expect(children[2].type, equals('button'));
        expect(children[2].props!['text'], equals('Get Started'));
      });

      test('should return gradient background payload for gradient prompt', () async {
        const prompt = 'Change the background to a linear gradient.';
        
        final result = await service.getUiPayload(prompt);
        
        expect(result.canvas!['style']['className'], equals('bg-gradient-to-r from-purple-400 to-pink-500'));
        expect(result.components, isNull);
      });

      test('should return empty payload for unmatched prompt', () async {
        const prompt = 'This is an unknown prompt that should not match anything.';
        
        final result = await service.getUiPayload(prompt);
        
        expect(result.canvas!['style']['className'], equals('bg-white'));
        expect(result.components, isNull);
      });

      test('should return empty payload for empty string prompt', () async {
        const prompt = '';
        
        final result = await service.getUiPayload(prompt);
        
        expect(result.canvas!['style']['className'], equals('bg-white'));
        expect(result.components, isNull);
      });

      test('should return red background payload for red background prompt', () async {
        const prompt = 'Make the canvas background red';
        
        final result = await service.getUiPayload(prompt);
        
        expect(result.canvas!['style']['backgroundColor'], equals('red'));
        expect(result.components, isNull);
      });

      test('should return blue gradient payload for blue gradient prompt', () async {
        const prompt = 'Apply a blue gradient to the canvas';
        
        final result = await service.getUiPayload(prompt);
        
        expect(result.canvas!['style']['gradient'], equals('blue'));
        expect(result.components, isNull);
      });

      test('should return multi-color gradient payload for multi-color gradient prompt', () async {
        const prompt = 'Apply a red to blue gradient to the canvas';
        
        final result = await service.getUiPayload(prompt);
        
        expect(result.canvas!['style']['gradient'], equals('red blue'));
        expect(result.components, isNull);
      });

      test('should return interactive button payload for interactive button prompt', () async {
        const prompt = 'Create a button that bounces when tapped';
        
        final result = await service.getUiPayload(prompt);
        
        expect(result.canvas!['style']['backgroundColor'], equals('dark'));
        expect(result.components, hasLength(1));
        expect(result.components!.first.type, equals('button'));
        expect(result.components!.first.props!['text'], equals('Tap me!'));
        expect(result.components!.first.props!['id'], equals('bounce-button'));
        expect(result.components!.first.actions!['onTap']['type'], equals('animate'));
        expect(result.components!.first.actions!['onTap']['animation'], equals('bounce'));
      });

      test('should return interactive card payload for interactive card prompt', () async {
        const prompt = 'Make a card that shakes when clicked';
        
        final result = await service.getUiPayload(prompt);
        
        expect(result.canvas!['style']['backgroundColor'], equals('blue'));
        expect(result.components, hasLength(1));
        expect(result.components!.first.type, equals('div'));
        expect(result.components!.first.props!['id'], equals('shake-card'));
        expect(result.components!.first.actions!['onTap']['type'], equals('animate'));
        expect(result.components!.first.actions!['onTap']['animation'], equals('shake'));
        expect(result.components!.first.children, hasLength(1));
        expect(result.components!.first.children!.first.type, equals('h1'));
        expect(result.components!.first.children!.first.props!['text'], equals('Click me to shake!'));
      });

      test('should return red ball payload for red ball prompt', () async {
        const prompt = 'add a red ball';
        
        final result = await service.getUiPayload(prompt);
        
        expect(result.components, hasLength(1));
        expect(result.components!.first.type, equals('div'));
        expect(result.components!.first.style!['className'], equals('w-20 h-20 bg-red-500 rounded-full'));
        expect(result.components!.first.children, isNull);
      });
    });
  });
}
