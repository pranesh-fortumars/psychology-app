# Project Blueprint

## Overview

This project is a Flutter application called "ClarityMind". It allows users to create an account, log in, and upload images to a personal gallery. The application is built with Firebase for authentication and storage.

## Features

*   **Authentication**:
    *   Users can sign up for a new account with an email and password.
    *   Users can log in with their existing credentials.
    *   Users can log out of the application.
*   **Image Gallery**:
    *   Authenticated users can upload images from their device's gallery.
    *   Uploaded images are displayed in a responsive grid or list view.
    *   Users can view images in a full-screen viewer.
    *   Users can delete their uploaded images.
    *   Users can share their images with other applications.
    *   Users can set a profile picture.
*   **UI**:
    *   The application has a consistent theme with a background image.
    *   The home screen displays a welcome message with the user's email.
    *   The image gallery has a search bar to filter images.
    *   The gallery view can be toggled between a grid view and a list view.
    *   The application includes a pull-to-refresh feature to reload the image gallery.

## Error Fixes and Refactoring

The following errors and warnings have been addressed:

*   **`const_with_non_const`**: This error was occurring in `lib/screens/login_screen.dart` because the `LoginScreen` constructor was declared as `const` while initializing a non-constant `AuthService` instance. This was resolved by removing the `const` keyword from the constructor.
*   **`use_build_context_synchronously`**: This warning was present in multiple files (`lib/screens/login_screen.dart`, `lib/screens/signup_screen.dart`, `lib/screens/home_screen.dart`, and `lib/screens/image_view_screen.dart`). It occurred when `Navigator.of(context)` was used after an `await` call. This was resolved by capturing the `Navigator` or `BuildContext` before the asynchronous operation.
*   **`static_access_to_instance_member` and `argument_type_not_assignable`**: These errors were occurring in `lib/screens/image_view_screen.dart` due to incorrect usage of the `share_plus` package. The `SharePlus.share()` method was being called as a static method, and the argument type was incorrect. This was resolved by using the correct class `Share` and its `share()` method.
