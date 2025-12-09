# API Quick Reference Guide

## Quick Access

### Entry Point
```dart
void main() // Application entry point with Device Preview
```

### Main Widgets

#### MainApp
```dart
class MainApp extends StatelessWidget
const MainApp({super.key})
Widget build(BuildContext context) → MaterialApp
```

#### PrincipalView
```dart
class PrincipalView extends StatefulWidget
const PrincipalView({super.key})
State<PrincipalView> createState() → _PrincipalViewState
```

### State Properties

```dart
// Form validation key
GlobalKey<FormState> formKey

// Text controllers
TextEditingController txtValor1  // First input value
TextEditingController txtValor2  // Second input value
```

### State Methods

```dart
Widget build(BuildContext context) → Scaffold with calculator UI
```

## Common Operations

### Validate Form
```dart
if (formKey.currentState!.validate()) {
  // Proceed with calculation
}
```

### Read Input Values
```dart
double v1 = double.parse(txtValor1.text);
double v2 = double.parse(txtValor2.text);
```

### Display Result
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Resultado: $resultado'),
    duration: Duration(seconds: 2),
  ),
);
```

### Available Operations
- **Soma**: `v1 + v2`
- **Multiplicação**: `v1 * v2`
- **Divisão**: `v1 / v2`

## Validation Rules

Both input fields validate:
1. Not null
2. Not empty
3. Valid numeric value (parseable as `double`)

## File Structure

```
lib/
  └── main.dart          # Main application code
test/
  └── widget_test.dart   # Widget tests
```

## Key Dependencies

- `flutter` - Core framework
- `device_preview: ^1.1.0` - Device preview tool
- `cupertino_icons: ^1.0.6` - iOS icons

For detailed documentation, see [API_DOCUMENTATION.md](./API_DOCUMENTATION.md)
