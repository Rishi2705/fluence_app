# Fluence App - BLoC Architecture Guide

This Flutter project is structured using the **BLoC (Business Logic Component)** architecture pattern with a centralized theme and color system.

## 📁 Project Structure

```
lib/
├── business_logic/          # Business logic layer
│   ├── blocs/              # BLoC state management
│   └── cubits/             # Cubit state management (simpler BLoCs)
├── core/                   # Core app functionality
│   ├── constants/          # App-wide constants
│   ├── theme/              # Centralized theming
│   └── utils/              # Utility functions
├── data/                   # Data layer
│   ├── data_sources/       # API calls, local storage
│   ├── models/             # Data models
│   └── repositories/       # Data repositories
├── presentation/           # UI layer
│   ├── pages/              # Screen widgets
│   └── widgets/            # Reusable UI components
└── fluence_app.dart        # Main exports file
```

## 🎨 Centralized Theme System

### Colors (`lib/core/theme/app_colors.dart`)
- **Primary Colors**: Main brand colors
- **Secondary Colors**: Accent colors
- **Neutral Colors**: Grays and backgrounds
- **Status Colors**: Success, warning, error states
- **Light/Dark Schemes**: Automatic theme switching support

### Theme Configuration (`lib/core/theme/app_theme.dart`)
- **Material 3 Support**: Uses the latest Material Design
- **Component Themes**: Pre-configured button, input, card themes
- **Typography**: Consistent text styling throughout the app
- **Light/Dark Modes**: Automatic system theme detection

### Usage Example
```dart
// Using theme colors
Container(
  color: Theme.of(context).colorScheme.primary,
  child: Text(
    'Hello World',
    style: Theme.of(context).textTheme.headlineMedium,
  ),
)

// Using app colors directly
Container(
  color: AppColors.primaryBlue,
  child: Text(
    'Hello World',
    style: AppTextStyles.h4,
  ),
)
```

## 🏗️ BLoC Architecture

### Events (`*_event.dart`)
Define all possible actions that can be performed:
```dart
abstract class CounterEvent extends Equatable {}

class CounterIncrement extends CounterEvent {}
class CounterDecrement extends CounterEvent {}
```

### States (`*_state.dart`)
Define all possible states of the feature:
```dart
abstract class CounterState extends Equatable {}

class CounterInitial extends CounterState {}
class CounterValue extends CounterState {
  final int value;
  // ...
}
```

### BLoC (`*_bloc.dart`)
Handles business logic and state transitions:
```dart
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterInitial()) {
    on<CounterIncrement>(_onIncrement);
    // ...
  }
}
```

### Usage in Widgets
```dart
// Provide BLoC
BlocProvider(
  create: (context) => CounterBloc(),
  child: MyWidget(),
)

// Listen to state changes
BlocBuilder<CounterBloc, CounterState>(
  builder: (context, state) {
    return Text('Count: ${state.value}');
  },
)

// Dispatch events
context.read<CounterBloc>().add(CounterIncrement());
```

## 📱 Key Features

### 1. Centralized Theme Management
- Change colors in `app_colors.dart` and see updates throughout the app
- Automatic light/dark theme switching
- Consistent spacing and typography

### 2. Scalable Architecture
- Separation of concerns (UI, Business Logic, Data)
- Easy to test and maintain
- Reusable components

### 3. State Management
- Predictable state updates with BLoC pattern
- Easy debugging with BLoC observer
- Reactive UI updates

## 🚀 Getting Started

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run the App
```bash
flutter run
```

### 3. Customize Colors
Edit `lib/core/theme/app_colors.dart` to change the app's color scheme:
```dart
static const Color primaryBlue = Color(0xFF2196F3); // Change this
```

### 4. Add New Features
1. Create model in `data/models/`
2. Create repository in `data/repositories/`
3. Create BLoC in `business_logic/blocs/`
4. Create UI in `presentation/pages/` or `presentation/widgets/`

## 📋 Constants and Spacing

### App Constants (`lib/core/constants/app_constants.dart`)
- App name, version, API URLs
- Validation rules, file limits
- Default values

### Spacing (`lib/core/constants/app_spacing.dart`)
- Consistent spacing values (xs, sm, md, lg, xl, xxl)
- Border radius values
- Elevation levels
- Icon sizes

### Text Styles (`lib/core/constants/app_text_styles.dart`)
- Pre-defined text styles for headings, body text, labels
- Button styles, error styles, link styles
- Consistent typography across the app

## 🎯 Best Practices

1. **Use the centralized theme system** instead of hardcoded colors
2. **Follow the BLoC pattern** for state management
3. **Create reusable widgets** for common UI components
4. **Use constants** for spacing, colors, and text styles
5. **Separate concerns** - keep business logic out of UI widgets
6. **Test your BLoCs** - they contain the core business logic

## 📦 Dependencies

- `flutter_bloc: ^8.1.6` - State management
- `equatable: ^2.0.5` - Value comparison for BLoC states/events

## 🤝 Contributing

When adding new features:
1. Follow the existing folder structure
2. Use the centralized theme system
3. Write tests for your BLoCs
4. Create reusable widgets when possible
5. Update this README if you add new architectural patterns