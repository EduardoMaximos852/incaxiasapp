
# Blueprint: Igrejinha Tour App

## Overview

This document outlines the development plan for a Flutter application designed to be a tourism guide for the city of Igrejinha. The app will feature information on attractions, services, and points of interest, following the visual design provided by the user.

The application will be built using a scalable MVVM (Model-View-ViewModel) architecture, with a feature-first project structure. Navigation will be handled declaratively using the `go_router` package.

## Style, Design, and Features (Initial Version)

### Design & Theme
- **Primary Colors:** A light, clean theme with purple as the main accent color for icons and orange for the primary call-to-action button (FloatingActionButton).
- **Typography:** Modern, clean fonts (e.g., from `google_fonts`) will be used to create a clear visual hierarchy.
- **Iconography:** Material Design icons will be used for categories and navigation items.
- **Layout:** The main screen will feature a `CustomScrollView` to accommodate different sections smoothly. A custom bottom navigation bar with a central Floating Action Button will be implemented.

### Features
- **Home Screen:** Displays a summary of tourism options.
  - Image banner at the top.
  - A grid of categories (Bars, Shopping, Events, etc.).
  - A horizontally scrolling list of "Attractions by neighborhood".
  - A vertically scrolling list of "Recent attractions".
- **Navigation:**
  - **GoRouter:** Manages all routes, including the main bottom navigation tabs.
  - **Bottom Navigation:**
    - `Descobrir` (Discover/Home)
    - `Favoritos` (Favorites)
    - `Profile` (User Profile)
    - A central `+` button (FAB).
- **Architecture:**
  - **MVVM:** Separation of UI (View), business logic (ViewModel), and data (Model).
  - **Feature-first:** Code will be organized into feature folders (e.g., `home`, `attractions`, `profile`).
  - **Dependency Injection:** `provider` will be used to make ViewModels and other services available to the UI.

## Current Plan: Initial Setup & Home Screen

1.  **Add Dependencies:**
    - `go_router`: For declarative routing.
    - `provider`: For state management and dependency injection.
    - `google_fonts`: For custom typography.
2.  **Project Structure:**
    - Create a feature-first directory structure (`/lib/core`, `/lib/data`, `/lib/domain`, `/lib/presentation`).
3.  **Setup Routing:**
    - Configure `GoRouter` with initial routes for the home screen and placeholder pages for other tabs.
4.  **Implement Theme:**
    - Create a custom `ThemeData` to match the app's color scheme and typography.
5.  **Build the Home Screen:**
    - Create the main `HomeScreen` widget.
    - Implement the custom bottom navigation bar with the floating action button.
    - Develop individual widgets for each section:
      - Top banner
      - Category grid
      - Attractions sections
6.  **Create ViewModels and Models:**
    - Define basic data models (`Category`, `Attraction`).
    - Create a `HomeViewModel` to provide data to the home screen.
7.  **Update `main.dart`:**
    - Integrate the theme, router, and providers into the main application widget.
