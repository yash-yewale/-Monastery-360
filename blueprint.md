
# Monastery360 - A Spiritual Travel Guide to Sikkim

## Overview

Monastery360 is a mobile application designed to be a serene and insightful spiritual travel guide to the monasteries of Sikkim. The app will provide users with a clean, minimalist, and modern interface that reflects the natural beauty and cultural heritage of the region.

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

### Sikkimese Motifs
- **Nature Influence**: Soft, organic shapes for UI elements.
- **Textile Patterns**: Subtle, abstract patterns inspired by local textiles will be used as faint background textures.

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
    - Add `cached_network_image` for network images.
    - Update `pubspec.yaml` to include assets.

2.  **Theming**:
    - Create a central theme file (`lib/theme.dart`).
    - Define the color scheme using `ColorScheme.fromSeed`.
    - Configure the `TextTheme` with 'Playfair Display' and 'Inter'.
    - Implement a `ThemeProvider` to toggle between light and dark modes.

3.  **Data Model and Data Source**:
    - Create a `Monastery` model in `lib/models/monastery_model.dart` with `id`, `name`, `location`, and `imageUrl`.
    - Create a dummy data source in `lib/data/app_data.dart` using image URLs.

4.  **Main Application File (`lib/main.dart`)**:
    - Set up the `ChangeNotifierProvider` for the `ThemeProvider`.
    - Configure the `MaterialApp` to use the custom themes.
    - Create a `MonasteryListScreen` as the home screen.

5.  **Monastery List Screen**:
    - Display a list of monasteries with dummy data.
    - Each list item will be a card with a network image and the monastery name.
    - Tapping a card will navigate to the `MonasteryDetailScreen`.

6.  **Monastery Detail Screen (`lib/monastery_detail_screen.dart`)**:
    - Implement the detailed design with a network hero image.
    - Display the monastery name using the 'Playfair Display' font.
    - Create the three action buttons ('Virtual Tour', 'History', 'Ask Guide') with appropriate icons and colors.
    - Add sections for "About This Monastery" and "Key Murals" with placeholder text.

7.  **Refinement and Review**:
    - Ensure the code is well-formatted and follows best practices.
    - Run `flutter analyze` to check for issues.
    - Verify that the app runs smoothly and the UI matches the design specifications.

## Current Task: Fix `imageAsset` vs `imageUrl` errors

**Plan:**

1.  **Analyze Project:** Run `flutter analyze` to identify errors.
2.  **Inspect Data Model:** Check `lib/models/monastery_model.dart` to confirm the correct property name for the image.
3.  **Correct Data Source:** Update `lib/data/app_data.dart` to use `imageUrl` and provide placeholder image URLs.
4.  **Update Detail Screen:** Modify `lib/screens/monastery_detail_screen.dart` to use `imageUrl` with `CachedNetworkImageProvider`.
5.  **Update List Screen:** Modify `lib/screens/monastery_list_screen.dart` to use `imageUrl` with `CachedNetworkImageProvider`.
6.  **Final Analysis:** Run `flutter analyze` again to ensure all issues are resolved.
7.  **Update Blueprint:** Update `blueprint.md` to reflect the changes.
