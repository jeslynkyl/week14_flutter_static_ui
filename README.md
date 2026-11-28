# Study Planner – Week 14 Flutter Static UI

**Course:** PC16 – Mobile Development with Lab
**Activity:** Week 14: Flutter Foundations & Static UI (Part 2)
**Student:** [Last Name, First Name]

A two-screen static Flutter prototype of the Study Planner app, based on my Week 2 Figma design.

## Screens

| Screen | File |
|---|---|
| Home (today's tasks) | `lib/screens/home_screen.dart` |
| Calendar | `lib/screens/calendar_screen.dart` |

**Original design (Figma):** [paste your Figma link here]

## How to preview each screen

Navigation is intentionally not implemented, since this is a static UI activity. To preview a screen, change one line in `lib/main.dart`:

```dart
const bool showCalendarScreen = false; // false = Home, true = Calendar
```

1. Set it to `false` for the Home screen or `true` for the Calendar screen.
2. Run `flutter run -d chrome`, or press `R` in the terminal to hot restart.

## Widgets used

`Scaffold`, `Stack` and `Positioned` (layered background, "+" button and nav bar), `Column`, `Row`, `Expanded`, `Container`, `SingleChildScrollView`, `GridView`, `Image.asset`, `Padding`, `SizedBox` and `Icon`.

## Project structure

```
lib/
├── main.dart
├── theme/app_theme.dart
├── screens/
└── widgets/
assets/images/
```

## Notes

- Colors and text styles are shared through `ThemeData` in `lib/theme/app_theme.dart`.
- The Calendar's selected date uses the theme's olive accent instead of Figma's purple, for consistency with the green palette.
- Buttons and fields are visual only. Navigation and interactions come in a later lesson.