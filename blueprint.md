
# Blueprint: Ceolin Mobilidade Urbana App

## Overview

This document outlines the plan for developing a Flutter application for "Ceolin Mobilidade Urbana", a ride-sharing service. The application will be built based on the provided HTML mockups, featuring separate interfaces for passengers and drivers, a profile selection screen, and a modern, clean design with light and dark themes.

## Features & Design

### Core Features:
- **Profile Selection:** A startup screen allowing users to select their role (Passenger, Driver, Attendant, Admin).
- **Passenger Interface:**
    - Home screen to request a ride with pickup and destination inputs.
    - View nearby drivers.
    - Bottom navigation for easy access to different sections.
- **Driver Interface:**
    - Dashboard to manage online/offline status.
    - View incoming ride requests.
    - History of completed rides.
    - Bottom navigation tailored for drivers.
- **Theming:**
    - Light and dark mode support.
    - Custom color schemes and typography to match the modern aesthetic of the mockups.
    - Use of "Plus Jakarta Sans" and "Inter" fonts via `google_fonts`.
- **Navigation:**
    - A clear and intuitive navigation flow between screens using `go_router`.

### Design Philosophy:
- **Modern & Clean:** The UI will be clean, with good use of whitespace and modern components.
- **Brand-aligned:** The app will use the "CEOLIN" branding and color schemes from the mockups.
- **User-Friendly:** The layout and navigation will be intuitive for both passengers and drivers.

## Development Plan

1.  **Project Setup:**
    - Add necessary dependencies: `google_fonts`, `provider`, and `go_router`.

2.  **Theming:**
    - Create a `theme.dart` file to define `ThemeData` for both light and dark modes.
    - Implement a `ThemeProvider` using `ChangeNotifier` to allow for theme switching.
    - Integrate the custom fonts and color palettes.

3.  **Screen Implementation:**
    - **`main.dart`:** Set up the main app structure, `ChangeNotifierProvider` for the theme, and configure `go_router`.
    - **`lib/screens/`:** Create the following screen files:
        - `selection_screen.dart`: The initial profile selection screen.
        - `passenger_home_screen.dart`: The main screen for passengers.
        - `driver_dashboard_screen.dart`: The main screen for drivers.
        - `driver_history_screen.dart`: The screen for drivers to view their ride history.

4.  **Routing:**
    - Define routes in `main.dart` using `GoRouter`:
        - `/`: The initial selection screen.
        - `/passenger`: The passenger home screen.
        - `/driver`: The driver dashboard.
        - `/driver/history`: The driver's ride history.

5.  **Initial UI Build:**
    - Translate the HTML mockups into Flutter widgets for each screen.
    - Focus on creating a visually accurate representation of the mockups.
    - Implement placeholder functionality for buttons and interactions.

6.  **Iteration & Refinement:**
    - Add interactivity to the UI elements.
    - Implement the navigation logic.
    - Ensure the app is responsive and looks good on various screen sizes.
