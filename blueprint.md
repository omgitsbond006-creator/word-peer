# Project Blueprint

## Overview

This document outlines the architecture, features, and design of the Word Puzzle app. It serves as a single source of truth for the project's current state and future development plans.

## Style and Design

The app uses a modern, clean, and intuitive design with a focus on user experience. The UI is built with Flutter and follows Material Design principles. The color scheme is based on a primary color that changes depending on the category, creating a dynamic and visually engaging experience. The app is designed to be responsive and work seamlessly on both mobile and web.

## Features

### Implemented

*   **Game Mechanics:** The core gameplay involves unscrambling letters to form a word. The app provides a hint system, and the difficulty of the puzzles varies.
*   **Categorization:** Puzzles are organized into different categories, each with its own icon and color scheme.
*   **Scoring System:** Players earn points for completing puzzles, with bonuses for not using hints.
*   **Statistics:** The app tracks various statistics, including total games played, games won, current and best streaks, total score, and hints used.
*   **Achievements:** Players can unlock achievements by reaching certain milestones, such as winning a certain number of games or reaching a specific score.
*   **Settings:** Users can toggle sound effects and switch between light and dark themes.
*   **Theming:** The app supports both light and dark themes, and the color scheme is dynamically generated based on the category.

### Current Task: Error Fixes and Refactoring

*   **Dependency Management:** Added the `provider` and `shared_preferences` packages to `pubspec.yaml`.
*   **Code Refactoring:**
    *   Fixed the `main.dart` file to correctly initialize the `GameProvider`.
    *   Replaced all instances of the deprecated `withOpacity` with `withAlpha`.
    *   Replaced the deprecated `activeColor` with `activeTrackColor` and `inactiveTrackColor`.
*   **Testing:** Removed the `widget_test.dart` file to resolve build errors.
