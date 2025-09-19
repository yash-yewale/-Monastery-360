
# Monastery360 - A Spiritual Travel Guide to Meghalaya

## Overview

Monastery360 is a mobile application designed to be a serene and insightful spiritual travel guide to the monasteries of Meghalaya. The app will provide users with a clean, minimalist, and modern interface that reflects the natural beauty and cultural heritage of the region.

## Design and Style Guide

### Aesthetic
- **Overall Style**: Clean, minimalist, and spacious UI with ample white space.
- **Color Palette**:
  - **Background**: Misty off-white/light grey (`#F5F5F5`).
  - **Primary Accents**: Deep forest green (`#1D472B`) and aqua blue (`#4E8D7C`).
  - **Call-to-Action**: Rich, earthy marigold orange (`#E76F51`).
- **Typography**:
  - **Headings**: 'Playfair Display' (a contemporary serif with elegant curves).
  - **Body Text**: 'Inter' (a clean, modern sans-serif).
- **Iconography**: Minimalist line art.

### Meghalayan Motifs
- **Nature Influence**: Soft, organic shapes for UI elements.
- **Textile Patterns**: Subtle, abstract patterns inspired by Khasi or Garo textiles will be used as faint background textures.

## Features

- **Monastery Listings**: A visually appealing list of monasteries.
- **Detailed Monastery View**: A dedicated screen for each monastery, featuring:
  - A full-width hero image.
  - Monastery name, location, and a short description.
  - Action buttons:
    - **Virtual Tour**: A 360-degree virtual tour experience.
    - **History**: Detailed historical information.
    - **Ask Guide**: An AI-powered guide to answer user questions.
- **Theming**: Support for both light and dark themes.
- **Navigation**: Intuitive navigation between the monastery list and detail screens.

## Implementation Plan

1.  **Setup and Dependencies**:
    - Add `google_fonts` for custom typography.
    - Add `provider` for theme management.
    - Create an `assets/images` folder and add a placeholder hero image.
    - Update `pubspec.yaml` to include assets.

2.  **Theming**:
    - Create a central theme file (`lib/theme.dart`).
    - Define the color scheme using `ColorScheme.fromSeed`.
    - Configure the `TextTheme` with 'Playfair Display' and 'Inter'.
    - Implement a `ThemeProvider` to toggle between light and dark modes.

3.  **Main Application File (`lib/main.dart`)**:
    - Set up the `ChangeNotifierProvider` for the `ThemeProvider`.
    - Configure the `MaterialApp` to use the custom themes.
    - Create a `MonasteryListScreen` as the home screen.

4.  **Monastery List Screen**:
    - Display a list of monasteries with dummy data.
    - Each list item will be a card with a small image and the monastery name.
    - Tapping a card will navigate to the `MonasteryDetailScreen`.

5.  **Monastery Detail Screen (`lib/monastery_detail_screen.dart`)**:
    - Implement the detailed design with a hero image.
    - Display the monastery name using the 'Playfair Display' font.
    - Create the three action buttons ('Virtual Tour', 'History', 'Ask Guide') with appropriate icons and colors.
    - Add sections for "About This Monastery" and "Key Murals" with placeholder text.

6.  **Refinement and Review**:
    - Ensure the code is well-formatted and follows best practices.
    - Run `flutter analyze` to check for issues.
    - Verify that the app runs smoothly and the UI matches the design specifications.
