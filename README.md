# Learn Money 💰

![coverage][coverage_badge]
[![style: very good analysis][very_good_analysis_badge]][very_good_analysis_link]
[![License: MIT][license_badge]][license_link]

A Flutter application for converting Vietnamese currency numbers to written words. Perfect for learning how to read and write Vietnamese money amounts!

## Features ✨

- **Number to Words Conversion**: Convert Vietnamese currency amounts from numbers to written words
- **Text-to-Speech**: Hear how Vietnamese money amounts are pronounced
- **Visual Highlighting**: Different number scales (đồng, nghìn, triệu, tỷ) are color-coded for easy recognition
- **Copy to Clipboard**: Quickly copy the numeric amount for use in other applications
- **Input Formatting**: Automatic thousands separator formatting as you type
- **Multi-platform Support**: Works on iOS, Android, Web, and Windows
- **Internationalization**: Built-in support for multiple languages

## Screenshots 📱

The app provides a clean, intuitive interface for currency conversion:
- Enter any amount using the numeric keyboard
- See the formatted number with thousands separators
- Read the equivalent amount in Vietnamese words with color-coded scales
- Use the speech feature to learn proper pronunciation
- Copy formatted numbers to clipboard with one tap

---

## Getting Started 🚀

### Prerequisites

- Flutter SDK (version 3.8.0 or higher)
- Dart SDK
- A code editor (VS Code, Android Studio, etc.)

### Installation

1. **Clone the repository**
   ```sh
   git clone https://github.com/your-username/learn_money.git
   cd learn_money
   ```

2. **Install dependencies**
   ```sh
   flutter pub get
   ```

3. **Run the app**
   ```sh
   flutter run
   ```

### Build Flavors

This project contains 3 flavors for different environments:

- **development** - For testing and debugging
- **staging** - For pre-production testing  
- **production** - For release builds

To run a specific flavor, use:

```sh
# Development
flutter run --flavor development --target lib/main_development.dart

# Staging
flutter run --flavor staging --target lib/main_staging.dart

# Production
flutter run --flavor production --target lib/main_production.dart
```

### Supported Platforms

Learn Money works on:
- 📱 iOS
- 🤖 Android 
- 🌐 Web
- 🪟 Windows

## Usage Examples 💡

Here are some examples of how the currency converter works:

| Input | Formatted Number | Vietnamese Words |
|-------|------------------|------------------|
| `50000` | `50,000` | **năm mươi** nghìn đồng |
| `1005` | `1,005` | **một** nghìn không trăm lẻ **năm** đồng |
| `2500000` | `2,500,000` | **hai** triệu **năm trăm** nghìn đồng |
| `1000000000` | `1,000,000,000` | **một** tỷ đồng |

### Currency Scale Colors

The app uses different colors to highlight currency scales:
- 🟢 **Đồng** (units) - Teal
- 🔵 **Nghìn** (thousands) - Indigo  
- 🟠 **Triệu** (millions) - Deep Orange
- 🟢 **Tỷ** (billions) - Green
- 🟣 **Nghìn tỷ** (trillions) - Purple

---

## Development & Testing 🧪

### Running Tests

To run all unit and widget tests:

```sh
flutter test --coverage
```

To run tests with additional options:

```sh
very_good test --coverage --test-randomize-ordering-seed random
```

### Coverage Reports

To view the generated coverage report:

```sh
# Generate Coverage Report
genhtml coverage/lcov.info -o coverage/

# Open Coverage Report (macOS/Linux)
open coverage/index.html

# Open Coverage Report (Windows)
start coverage/index.html
```

### Code Quality

This project uses [Very Good Analysis](https://pub.dev/packages/very_good_analysis) for maintaining high code quality and follows Flutter best practices.

---

## Architecture 🏗️

This project follows clean architecture principles and uses:

- **BLoC Pattern**: For state management using `flutter_bloc`
- **Cubit**: Simplified state management for the currency converter
- **Repository Pattern**: Clean separation of data and business logic
- **Dependency Injection**: Using `BlocProvider` for dependency management

### Key Dependencies

- `flutter_bloc` - State management
- `flutter_tts` - Text-to-speech functionality  
- `fluttertoast` - Toast notifications
- `equatable` - Value equality for state classes
- `intl` - Internationalization support

---

## Internationalization 🌐

This project supports internationalization using Flutter's built-in localization system.

### Adding New Strings

1. Open the `app_en.arb` file at `lib/l10n/arb/app_en.arb`

```arb
{
    "@@locale": "en",
    "currencyAppBarTitle": "Currency",
    "@currencyAppBarTitle": {
        "description": "Title for Currency converter page"
    }
}
```

2. Add your new localization key:

```arb
{
    "@@locale": "en",
    "currencyAppBarTitle": "Currency",
    "@currencyAppBarTitle": {
        "description": "Title for Currency converter page"
    },
    "newFeatureTitle": "New Feature",
    "@newFeatureTitle": {
        "description": "Title for the new feature"
    }
}
```

3. Use the string in your code:

```dart
import 'package:learn_money/l10n/l10n.dart';

@override
Widget build(BuildContext context) {
  final l10n = context.l10n;
  return Text(l10n.newFeatureTitle);
}
```

### Adding Supported Locales

Update the `CFBundleLocalizations` array in the `Info.plist` at `ios/Runner/Info.plist` to include the new locale.

```xml
    ...

    <key>CFBundleLocalizations</key>
	<array>
		<string>en</string>
		<string>es</string>
	</array>

    ...
```

### Adding Translations

1. For each supported locale, add a new ARB file in `lib/l10n/arb`.

```
├── l10n
│   ├── arb
│   │   ├── app_en.arb
│   │   └── app_es.arb
```

2. Add the translated strings to each `.arb` file:

`app_en.arb`

```arb
{
    "@@locale": "en",
    "counterAppBarTitle": "Counter",
    "@counterAppBarTitle": {
        "description": "Text shown in the AppBar of the Counter Page"
    }
}
```

`app_es.arb`

```arb
{
    "@@locale": "es",
    "counterAppBarTitle": "Contador",
    "@counterAppBarTitle": {
        "description": "Texto mostrado en la AppBar de la página del contador"
    }
}
```

### Generating Translations

To use the latest translation changes:

```sh
flutter gen-l10n --arb-dir="lib/l10n/arb"
```

Or simply run the app and code generation will happen automatically:

```sh
flutter run
```

---

## Contributing 🤝

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

### Development Guidelines

1. Follow the existing code style and architecture patterns
2. Add tests for new features
3. Update documentation as needed
4. Ensure all tests pass before submitting PR

## License 📄

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments 🙏

- Built with [Very Good CLI](https://github.com/VeryGoodOpenSource/very_good_cli) 🤖
- Uses [Very Good Analysis](https://pub.dev/packages/very_good_analysis) for code quality
- Follows [Flutter internationalization guide](https://flutter.dev/docs/development/accessibility-and-localization/internationalization)

[coverage_badge]: coverage_badge.svg
[license_badge]: https://img.shields.io/badge/license-MIT-blue.svg
[license_link]: https://opensource.org/licenses/MIT
[very_good_analysis_badge]: https://img.shields.io/badge/style-very_good_analysis-B22C89.svg
[very_good_analysis_link]: https://pub.dev/packages/very_good_analysis
