# Gemma Fine-Tuning Flutter App

A Flutter application demonstrating **on-device AI** with a fine-tuned Gemma model for natural language-based UI control through function calling.

![Flutter](https://img.shields.io/badge/Flutter-3.9.2-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.9.2-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)

## 🌟 Overview

This application showcases the power of **fine-tuned language models** running entirely on-device. Users can control the app's UI elements using natural language commands, which are interpreted by a custom fine-tuned Gemma model that generates function calls to modify the interface.

### Key Features

- 🤖 **On-Device AI**: Runs a fine-tuned Gemma model locally without internet connectivity
- 🎨 **Natural Language UI Control**: Change themes, colors, and text sizes using conversational commands
- ⚡ **Function Calling**: Demonstrates LLM-powered tool use for UI manipulation
- 🎯 **Custom Fine-Tuning**: Uses a model specifically trained for UI control tasks
- 💬 **Interactive Chat Interface**: Beautiful, modern chat UI with real-time responses

## 🚀 Features

### Supported Commands

The app understands natural language commands and executes the following functions:

| Function | Description | Example Commands |
|----------|-------------|------------------|
| `change_theme` | Switch between light, dark, and system themes | "Switch to dark mode", "Use light theme" |
| `change_background_color` | Change the background color | "Make the background blue", "Change color to purple" |
| `change_text_color` | Modify text color (white/black) | "Change text to white", "Make text black" |
| `change_text_size` | Adjust text size (small/medium/large) | "Make text larger", "Use small font" |

### UI Highlights

- **Gradient Loading Screen**: Beautiful animated loading experience
- **Modern Chat Interface**: Clean, Material 3 design with smooth animations
- **Real-time Updates**: Instant visual feedback when commands are executed
- **Error Handling**: Graceful error messages and retry mechanisms

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK**: Version 3.9.2 or higher
- **Dart SDK**: Version 3.9.2 or higher
- **Android Studio** or **Xcode** (for mobile development)
- **Git**: For version control

### Platform Support

- ✅ Android
- ✅ iOS
- ✅ Linux
- ✅ macOS
- ✅ Windows
- ✅ Web

## 🛠️ Installation

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/gemma_fine_tuning_app.git
cd gemma_fine_tuning_app
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Add Your Fine-Tuned Model

Place your fine-tuned Gemma model file in the assets directory:

```
assets/models/functiongemma-fine-tuned.task
```

> **Note**: The model file should be a `.task` file generated from your fine-tuning process.

### 4. Run the App

```bash
# For Android/iOS
flutter run

# For Web
flutter run -d chrome

# For Desktop (Windows/macOS/Linux)
flutter run -d windows  # or macos, linux
```

## 🏗️ Project Structure

```
lib/
├── main.dart              # App entry point and loading screen
├── app_state.dart         # Global app state management
├── chat_screen.dart       # Main chat interface
├── gemma_service.dart     # Gemma model initialization and tool definitions
└── ui_dispatcher.dart     # Function call execution and UI updates

assets/
└── models/
    └── functiongemma-fine-tuned.task  # Fine-tuned model file
```

## 🧠 Architecture

### Model Integration

The app uses the `flutter_gemma` package to run the Gemma model on-device:

```dart
// Initialize the model
await FlutterGemma.initialize();

// Install custom fine-tuned model
await FlutterGemma.installModel(
  modelType: ModelType.functionGemma,
).fromAsset('models/functiongemma-fine-tuned.task').install();

// Create chat session with tools
chat = await model.createChat(
  tools: _tools, 
  supportsFunctionCalls: true
);
```

### State Management

Uses the **Provider** pattern for reactive state management:

- `AppState`: Manages theme mode, background color, text color, and text size
- Real-time UI updates when state changes

### Function Calling Flow

1. **User Input**: User types a natural language command
2. **Model Processing**: Gemma model interprets the command
3. **Function Call**: Model generates a function call with parameters
4. **UI Dispatcher**: Executes the function and updates app state
5. **Visual Feedback**: UI reflects the changes instantly

## 🎯 Usage Examples

### Example Conversations

**Changing Theme:**
```
User: "Switch to dark mode"
App: ✓ Changed theme to dark
```

**Changing Colors:**
```
User: "Make the background purple and text white"
App: ✓ Changed background color to purple
     ✓ Changed text color to white
```

**Adjusting Text Size:**
```
User: "I need larger text"
App: ✓ Changed text size to large
```

## 🔧 Configuration

### Model Parameters

Adjust model behavior in `gemma_service.dart`:

```dart
model = await FlutterGemma.getActiveModel(
  maxTokens: 1024,              // Maximum response length
  preferredBackend: PreferredBackend.cpu,  // CPU or GPU
);
```

### Tool Definitions

Tools are defined to match the training data format:

```dart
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
)
```

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_gemma` | ^0.11.16 | On-device Gemma model integration |
| `provider` | ^6.1.2 | State management |
| `cupertino_icons` | ^1.0.8 | iOS-style icons |

## 🧪 Fine-Tuning Your Own Model

To create your own fine-tuned model:

1. **Prepare Training Data**: Create JSONL files with user requests and corresponding function calls
2. **Fine-Tune**: Use the Gemma fine-tuning pipeline with your dataset
3. **Export**: Convert to `.task` format
4. **Replace**: Update the model file in `assets/models/`

### Training Data Format

```json
{
  "messages": [
    {
      "role": "user",
      "content": "Make the background blue"
    },
    {
      "role": "assistant",
      "tool_calls": [
        {
          "name": "change_background_color",
          "arguments": {"color": "blue"}
        }
      ]
    }
  ]
}
```

## 🐛 Troubleshooting

### Model Loading Issues

**Problem**: Model fails to load
**Solution**: Ensure the `.task` file is in the correct location and the path in `gemma_service.dart` matches

### Function Calls Not Working

**Problem**: Commands don't trigger UI changes
**Solution**: Verify tool definitions match your training data exactly

### Performance Issues

**Problem**: Slow response times
**Solution**: Try using GPU backend or reduce `maxTokens`

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Google DeepMind** for the Gemma model
- **Flutter Team** for the amazing framework
- **flutter_gemma** package maintainers

## 📞 Contact

For questions or feedback, please open an issue on GitHub.

---

**Built with ❤️ using Flutter and Gemma**
