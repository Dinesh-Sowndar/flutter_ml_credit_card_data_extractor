# Code Structure

This document explains the code structure of the Flutter Credit/Debit Card Data Extractor application.

## Directory Structure

```
lib/
├── animation/
├── pages/
├── utils/
├── widgets/
└── main.dart
```

## Key Components

### 1. `lib/main.dart`
The entry point of the application. It configures the `MaterialApp`, sets up the theme, and launches the `ScannerPage` as the home screen.

### 2. `lib/pages/`
Contains the application's screens (pages).

-   **`scanner_page.dart`**: This is the core component of the app.
    -   **Functionality**: Handles camera initialization, permissions, and real-time image processing.
    -   **ML Kit Integration**: Uses `google_mlkit_text_recognition` to process camera frames.
    -   **Logic**: It extracts text blocks from the image and applies Regex patterns to identify card numbers and expiry dates.
    -   **Navigation**: Once a card is detected, it navigates to the `ResultPage`.

-   **`result_page.dart`**: Displays the extracted card details.
    -   **Functionality**: Shows the detected card number and expiry date.
    -   **Editing**: Allows the user to manually edit the extracted information if needed.
    -   **UI**: Uses `CreditCardWidget` to display the card visually.

### 3. `lib/widgets/`
Contains reusable UI components.

-   **`credit_card_widget.dart`**: A visual representation of a credit/debit card. It displays the card number, expiry date, and placeholders for other details like CVV.

### 4. `lib/utils/`
Helper functions and utilities.

-   **`input_image_from_camera_image.dart`**: A critical utility that converts the raw `CameraImage` stream from the camera plugin into an `InputImage` format required by Google ML Kit. It handles platform-specific image rotation and format issues (Android/iOS).
-   **`card_input_formatter.dart`**: Provides input formatting for the card number field (e.g., adding spaces every 4 digits).
-   **`string_utils.dart`**: Helper functions for string manipulation, used for formatting the detected text.
-   **`month_year_picker.dart`**: A utility widget or function to allow users to pick the expiry month and year comfortably.

### 5. `lib/animation/`
-   **`fade_animation.dart`**: Contains custom animation widgets (likely used for transitions in the `ResultPage`).

## Data Flow

1.  **ScannerPage**: User points camera at card -> Camera stream -> `input_image_from_camera_image` -> ML Kit Text Recognizer.
2.  **Detection**: Text Recognizer returns text -> Regex processing identifies card number & date.
3.  **ResultPage**: Extracted data is passed to `ResultPage` -> User verifies/edits -> Ready for submission/use.
