# CC105 Atomic Design Refactor — Messy Catalog

This folder contains the refactored `lib/` source for the instructor's `cc105-atomic-design-refactor` starter repository.

## Folder Structure

```text
lib/
├── main.dart
├── models/
│   ├── product.dart
│   └── product_form_data.dart
└── ui/
    ├── atoms/
    │   ├── catalog_dropdown_field.dart
    │   ├── catalog_text_field.dart
    │   ├── catalog_text_form_field.dart
    │   ├── delete_button.dart
    │   ├── primary_button.dart
    │   ├── product_icon.dart
    │   ├── section_title.dart
    │   └── submit_button.dart
    ├── molecules/
    │   ├── product_actions.dart
    │   ├── product_category_field.dart
    │   ├── product_description_field.dart
    │   ├── product_info.dart
    │   ├── product_name_field.dart
    │   ├── product_price_field.dart
    │   └── search_section.dart
    ├── organisms/
    │   ├── add_product_form.dart
    │   ├── catalog_app_bar.dart
    │   ├── catalog_section.dart
    │   └── product_card.dart
    ├── templates/
    │   └── catalog_template.dart
    └── pages/
        └── catalog_page.dart
```

## How to Use It with the Starter Repo

1. Clone the instructor starter repository.
2. Replace the starter repository's `lib/` folder with this package's `lib/` folder.
3. Keep the starter repository's existing `android/`, `ios/`, `web/`, `windows/`, `linux/`, and `macos/` folders.
4. You can also use the included `pubspec.yaml` and `analysis_options.yaml`, which match the starter dependency setup.
5. Run:

```bash
flutter pub get
flutter run
```

Then verify search, Add to Cart, delete, validation, and Add Product behavior.

The full assignment justification is in `SUBMISSION_WRITEUP.md`.
