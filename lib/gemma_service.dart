import 'package:flutter_gemma/flutter_gemma.dart';

class GemmaService {
  late final InferenceModel model;
  late final InferenceChat chat;

  // Tools matching what the model was TRAINED on
  final List<Tool> _tools = [
    Tool(
      name: 'change_theme',
      description: 'Change application theme',
      parameters: {
        'type': 'object',
        'properties': {
          'theme': {
            'type': 'string',
            'enum': ['light', 'dark', 'system'],
          },
        },
        'required': ['theme'],
      },
    ),
    Tool(
      name: 'change_background_color',
      description: 'Change background color',
      parameters: {
        'type': 'object',
        'properties': {
          'color': {
            'type': 'string',
            'enum': [
              'red',
              'blue',
              'green',
              'black',
              'white',
              'yellow',
              'purple',
              'orange',
            ],
          },
        },
        'required': ['color'],
      },
    ),
    Tool(
      name: 'change_text_color',
      description: 'Change text color',
      parameters: {
        'type': 'object',
        'properties': {
          'color': {
            'type': 'string',
            'enum': ['white', 'black'],
          },
        },
        'required': ['color'],
      },
    ),
    Tool(
      name: 'change_text_size',
      description: 'Change text size',
      parameters: {
        'type': 'object',
        'properties': {
          'size': {
            'type': 'string',
            'enum': ['small', 'medium', 'large'],
          },
        },
        'required': ['size'],
      },
    ),
    Tool(
      name: 'change_app_title',
      description: 'Change application title',
      parameters: {
        'type': 'object',
        'properties': {
          'title': {'type': 'string'},
        },
        'required': ['title'],
      },
    ),
    Tool(
      name: 'show_alert',
      description: 'Show alert dialog',
      parameters: {
        'type': 'object',
        'properties': {
          'title': {'type': 'string'},
          'message': {'type': 'string'},
        },
        'required': ['title', 'message'],
      },
    ),
  ];

  Future<void> init() async {
    // Check if model is already installed
    final isInstalled = await FlutterGemma.isModelInstalled('functionGemma');

    if (!isInstalled) {
      await FlutterGemma.installModel(
        modelType: ModelType.functionGemma,
      ).fromAsset('models/orchestrix-actions.task').install();
    }

    // Create model instance
    model = await FlutterGemma.getActiveModel(
      maxTokens: 1024,
      preferredBackend: PreferredBackend.cpu,
    );

    // Create chat session with tools
    chat = await model.createChat(tools: _tools, supportsFunctionCalls: true);
  }
}
