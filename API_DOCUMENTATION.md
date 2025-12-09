# API Documentation

## Table of Contents
1. [Overview](#overview)
2. [Entry Point](#entry-point)
3. [MainApp Widget](#mainapp-widget)
4. [PrincipalView Widget](#principalview-widget)
5. [Usage Examples](#usage-examples)
6. [Dependencies](#dependencies)

---

## Overview

This Flutter application is a simple calculator that performs basic arithmetic operations (addition, multiplication, and division) on two numeric inputs. The app features form validation, Material Design UI, and Device Preview integration for testing across different device sizes.

**Project Name:** testegithub  
**Version:** 1.0.0+1  
**Flutter SDK:** >=3.3.0 <4.0.0

---

## Entry Point

### `main()`

The application entry point that initializes the Flutter app with Device Preview enabled.

**Location:** `lib/main.dart`

**Signature:**
```dart
void main()
```

**Description:**
- Wraps the application in a `DevicePreview` widget for testing on different device configurations
- Initializes the `MainApp` widget as the root of the widget tree
- Device Preview is enabled by default for development purposes

**Usage:**
```dart
void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => MainApp(),
    ),
  );
}
```

**Parameters:** None

**Returns:** `void`

**Notes:**
- Device Preview can be disabled by setting `enabled: false` for production builds
- The `builder` callback receives a `BuildContext` and returns the `MainApp` widget

---

## MainApp Widget

### `MainApp`

A stateless widget that serves as the root widget of the application, configuring the Material Design theme and navigation.

**Location:** `lib/main.dart`

**Class Declaration:**
```dart
class MainApp extends StatelessWidget
```

**Constructor:**
```dart
const MainApp({super.key})
```

**Parameters:**
- `key` (optional): A `Key` object used to identify this widget in the widget tree

**Public Methods:**

#### `build(BuildContext context)`

Builds the widget tree for the application.

**Signature:**
```dart
Widget build(BuildContext context)
```

**Parameters:**
- `context` (required): The `BuildContext` for this widget

**Returns:** `Widget` - A `MaterialApp` widget configured with:
- Debug banner disabled
- Title: "Meu App"
- Home screen: `PrincipalView`

**Example:**
```dart
@override
Widget build(BuildContext context) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Meu App',
    home: PrincipalView(),
  );
}
```

**Properties:**
- None (stateless widget)

---

## PrincipalView Widget

### `PrincipalView`

A stateful widget that provides the main user interface for the calculator application. It includes form validation, text input fields, and calculation buttons.

**Location:** `lib/main.dart`

**Class Declaration:**
```dart
class PrincipalView extends StatefulWidget
```

**Constructor:**
```dart
const PrincipalView({super.key})
```

**Parameters:**
- `key` (optional): A `Key` object used to identify this widget in the widget tree

**Public Methods:**

#### `createState()`

Creates the mutable state for this widget.

**Signature:**
```dart
State<PrincipalView> createState()
```

**Returns:** `State<PrincipalView>` - An instance of `_PrincipalViewState`

**Example:**
```dart
@override
State<PrincipalView> createState() => _PrincipalViewState();
```

---

### `_PrincipalViewState`

The state class for `PrincipalView` that manages form state, text controllers, and calculation logic.

**Location:** `lib/main.dart`

**Class Declaration:**
```dart
class _PrincipalViewState extends State<PrincipalView>
```

**Public Properties:**

#### `formKey`

A global key used to access the form's state for validation.

**Type:** `GlobalKey<FormState>`

**Usage:**
```dart
var formKey = GlobalKey<FormState>();
```

**Access:** Used to validate form fields before performing calculations

---

#### `txtValor1`

Text editing controller for the first input value.

**Type:** `TextEditingController`

**Usage:**
```dart
var txtValor1 = TextEditingController();
```

**Access:** 
- Reading: `txtValor1.text`
- Clearing: `txtValor1.clear()`

---

#### `txtValor2`

Text editing controller for the second input value.

**Type:** `TextEditingController`

**Usage:**
```dart
var txtValor2 = TextEditingController();
```

**Access:**
- Reading: `txtValor2.text`
- Clearing: `txtValor2.clear()`

---

**Public Methods:**

#### `build(BuildContext context)`

Builds the widget tree for the calculator interface.

**Signature:**
```dart
Widget build(BuildContext context)
```

**Parameters:**
- `context` (required): The `BuildContext` for this widget

**Returns:** `Widget` - A `Scaffold` containing:
- A `Form` widget with validation
- Two `TextFormField` widgets for numeric input
- An image asset display
- Three `ElevatedButton` widgets for calculations (Sum, Multiplication, Division)

**UI Components:**

1. **Image Display**
   - Displays an image from `lib/imagens/imagen.jpg`
   - Dimensions: 200x200 pixels

2. **TextFormField for Valor 1**
   - Label: "Valor 1"
   - Font size: 32
   - Validation: Ensures non-null, non-empty, and numeric input
   - Error messages:
     - "Informe um valor" (if null or empty)
     - "Informe um valor NUMÉRICO" (if not a valid number)

3. **TextFormField for Valor 2**
   - Label: "Valor 2"
   - Font size: 32
   - Validation: Same as Valor 1

4. **Calculation Buttons**
   - **Soma (Sum)**: Adds Valor 1 and Valor 2
   - **Multiplicação (Multiplication)**: Multiplies Valor 1 and Valor 2
   - **Divisão (Division)**: Divides Valor 1 by Valor 2

**Button Styling:**
- Background color: `Colors.blue.shade100`
- Foreground color: `Colors.blue.shade900`
- Minimum size: `Size(10, 10)` or `Size(20, 10)`

**Calculation Flow:**
1. User enters values in both text fields
2. User taps a calculation button
3. Form validation is triggered
4. If validation passes:
   - Values are parsed as `double`
   - Calculation is performed
   - Result is displayed in a `SnackBar` for 2 seconds
5. If validation fails:
   - Error messages are displayed below the invalid fields

**Example:**
```dart
@override
Widget build(BuildContext context) {
  return Scaffold(
    body: Padding(
      padding: EdgeInsets.fromLTRB(50, 100, 50, 100),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            // Image, TextFields, and Buttons
          ],
        ),
      ),
    ),
  );
}
```

---

## Usage Examples

### Basic Usage

#### Example 1: Running the Application

```dart
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:testegithub/main.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => MainApp(),
    ),
  );
}
```

#### Example 2: Accessing Form Values Programmatically

```dart
// Get the first value
String value1 = txtValor1.text;
double num1 = double.parse(value1);

// Get the second value
String value2 = txtValor2.text;
double num2 = double.parse(value2);

// Perform custom calculation
double customResult = num1 - num2;
```

#### Example 3: Programmatic Form Validation

```dart
// Validate the form
if (formKey.currentState!.validate()) {
  // Form is valid, proceed with calculation
  double v1 = double.parse(txtValor1.text);
  double v2 = double.parse(txtValor2.text);
  double result = v1 + v2;
  
  // Display result
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('Resultado: $result'),
      duration: Duration(seconds: 2),
    ),
  );
} else {
  // Form validation failed
  print('Please fix the errors in the form');
}
```

#### Example 4: Clearing Form Fields

```dart
// Clear both input fields
txtValor1.clear();
txtValor2.clear();

// Optionally trigger rebuild
setState(() {});
```

#### Example 5: Custom Validation Message

To customize validation, modify the `validator` function in the `TextFormField`:

```dart
TextFormField(
  controller: txtValor1,
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Este campo é obrigatório';
    }
    final num = double.tryParse(value);
    if (num == null) {
      return 'Por favor, insira um número válido';
    }
    if (num < 0) {
      return 'Por favor, insira um número positivo';
    }
    return null; // Validation passed
  },
)
```

#### Example 6: Adding a New Calculation Operation

To add a subtraction button, add this to the button Row:

```dart
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue.shade100,
    foregroundColor: Colors.blue.shade900,
    minimumSize: Size(20, 10),
  ),
  onPressed: () {
    if (formKey.currentState!.validate()) {
      setState(() {
        double v1 = double.parse(txtValor1.text);
        double v2 = double.parse(txtValor2.text);
        double resultado = v1 - v2;
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Resultado: $resultado'),
            duration: Duration(seconds: 2),
          ),
        );
      });
    }
  },
  child: Text(
    'Subtração',
    style: TextStyle(fontSize: 13),
  ),
),
```

---

## Dependencies

### Production Dependencies

1. **flutter** (SDK)
   - Core Flutter framework
   - Version: Included with Flutter SDK

2. **cupertino_icons** (^1.0.6)
   - iOS-style icons for Cupertino widgets
   - Used for: iOS-style UI elements

3. **device_preview** (^1.1.0)
   - Tool for previewing apps on different device configurations
   - Used for: Development and testing across device sizes

### Development Dependencies

1. **flutter_test** (SDK)
   - Testing framework for Flutter applications
   - Used for: Unit and widget testing

2. **flutter_lints** (^3.0.0)
   - Recommended linting rules for Flutter
   - Used for: Code quality and style enforcement

---

## Widget Tree Structure

```
main()
└── DevicePreview
    └── MainApp (StatelessWidget)
        └── MaterialApp
            └── PrincipalView (StatefulWidget)
                └── Scaffold
                    └── Padding
                        └── Form
                            └── Column
                                ├── Image.asset
                                ├── TextFormField (Valor 1)
                                ├── SizedBox
                                ├── TextFormField (Valor 2)
                                ├── SizedBox
                                └── Row
                                    ├── ElevatedButton (Soma)
                                    ├── Expanded
                                    │   └── ElevatedButton (Multiplicação)
                                    └── ElevatedButton (Divisão)
```

---

## Validation Rules

### TextFormField Validation

Both input fields (`txtValor1` and `txtValor2`) follow these validation rules:

1. **Null Check**: Field cannot be null
2. **Empty Check**: Field cannot be empty
3. **Numeric Check**: Value must be parseable as a `double`

**Validation Function:**
```dart
validator: (value) {
  if (value == null) {
    return 'Informe um valor';
  } else if (value.isEmpty) {
    return 'Informe um valor';
  } else if (double.tryParse(value) == null) {
    return 'Informe um valor NUMÉRICO';
  }
  return null; // Validation passed
}
```

**Error Messages:**
- `"Informe um valor"` - Displayed when field is null or empty
- `"Informe um valor NUMÉRICO"` - Displayed when value cannot be parsed as a number

---

## Styling and Theming

### Color Scheme

- **Button Background**: `Colors.blue.shade100` (Light blue)
- **Button Foreground**: `Colors.blue.shade900` (Dark blue)
- **Button Minimum Size**: `Size(10, 10)` or `Size(20, 10)`

### Typography

- **Input Field Font Size**: 32
- **Button Text Font Size**: 13

### Layout

- **Padding**: `EdgeInsets.fromLTRB(50, 100, 50, 100)`
- **Image Dimensions**: 200x200 pixels
- **Spacing**: `SizedBox(height: 30)` between elements

---

## Error Handling

### Division by Zero

**Current Behavior:** The app does not explicitly handle division by zero. If the user enters 0 as Valor 2 and clicks "Divisão", the result will be `Infinity` or `-Infinity` depending on the sign of Valor 1.

**Recommended Enhancement:**
```dart
if (v2 == 0) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('Erro: Divisão por zero não é permitida'),
      duration: Duration(seconds: 3),
      backgroundColor: Colors.red,
    ),
  );
  return;
}
```

### Invalid Number Format

Handled by form validation. Non-numeric input displays an error message and prevents calculation.

---

## Best Practices

1. **Form Validation**: Always validate user input before performing calculations
2. **Error Messages**: Provide clear, user-friendly error messages
3. **State Management**: Use `setState()` to update UI after state changes
4. **Resource Management**: Dispose of `TextEditingController` instances in `dispose()` method (currently not implemented but recommended)

### Recommended Enhancement: Dispose Controllers

```dart
@override
void dispose() {
  txtValor1.dispose();
  txtValor2.dispose();
  super.dispose();
}
```

---

## Testing

### Widget Test Example

The project includes a basic widget test in `test/widget_test.dart`. To run tests:

```bash
flutter test
```

### Manual Testing Checklist

- [ ] Enter valid numbers in both fields and test each operation
- [ ] Test form validation with empty fields
- [ ] Test form validation with non-numeric input
- [ ] Test division by zero scenario
- [ ] Test negative numbers
- [ ] Test decimal numbers
- [ ] Verify SnackBar appears with correct results
- [ ] Test on different device sizes using Device Preview

---

## Troubleshooting

### Common Issues

1. **Image Not Found**
   - Ensure `lib/imagens/imagen.jpg` exists
   - Check that the image path is correct in `pubspec.yaml` assets section

2. **Form Validation Not Working**
   - Ensure `formKey` is properly initialized
   - Verify `formKey.currentState!.validate()` is called before calculations

3. **Device Preview Not Showing**
   - Check that `device_preview` package is installed: `flutter pub get`
   - Verify `enabled: true` in DevicePreview configuration

---

## Version History

- **1.0.0+1**: Initial release
  - Basic calculator functionality
  - Form validation
  - Three operations: Addition, Multiplication, Division
  - Device Preview integration

---

## License

This project is a Flutter application template. See Flutter documentation for licensing information.

---

## Support

For issues and questions:
- Flutter Documentation: https://docs.flutter.dev/
- Flutter Cookbook: https://docs.flutter.dev/cookbook
- Device Preview: https://pub.dev/packages/device_preview
