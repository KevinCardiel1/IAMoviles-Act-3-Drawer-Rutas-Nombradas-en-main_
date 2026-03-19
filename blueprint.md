# Floreria Ajolote - Blueprint

## Overview

This document outlines the structure and implementation plan for the "FLORERIA AJOLOTE" Flutter application. The app will feature a main screen with a navigation drawer, allowing users to navigate to different pages showcasing the flower shop's products and information.

## Style, Design, and Features

*   **Navigation:** The app uses a `Drawer` for primary navigation.
*   **Routing:** Named routes are used for clean and maintainable navigation.
*   **UI:** The design is simple and clean, with a consistent color scheme and layout for each page. Each content page displays a relevant image.
*   **App Bar:** Each page has a custom-colored `AppBar`.
*   **Drawer Header:** The `Drawer` includes a `UserAccountsDrawerHeader` with a logo, the business name, and contact details.

## Current Plan

1.  **Create File Structure:**
    *   Create the directory `lib/LasPaginas`.
    *   Create the following files for the pages:
        *   `lib/LasPaginas/inicio.dart`
        *   `lib/LasPaginas/flores.dart`
        *   `lib/LasPaginas/macetas.dart`
        *   `lib/LasPaginas/cuidado.dart`
        *   `lib/LasPaginas/contacto.dart`

2.  **Implement Page Widgets:**
    *   Populate each new file with a `StatelessWidget` for the corresponding page.
    *   Each page will have a `Scaffold` with an `AppBar` and a centered `Image.network`.
    *   The `MiDrawer` widget will be included in each page's `Scaffold`.

3.  **Update `main.dart`:**
    *   Modify `lib/main.dart` to import the new page files.
    *   Define all the named routes (`/`, `/flores`, `/macetas`, `/cuidado`, `/contacto`) in the `MaterialApp` widget.
    *   Include a complete `MiDrawer` widget with all navigation links, including the one for `/contacto`.
    *   Set the `PaginaInicio` widget as the home route (`/`).
