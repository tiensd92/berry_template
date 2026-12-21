# berry_template

A reusable Flutter admin/CMS UI component library providing the Berry design system: light/dark theme, responsive dashboard layouts, PlutoGrid-powered data tables, FL Chart cards, navigation drawers, dialogs, and form controls.

## Features

- **Theme & Typography:** `BerryTheme`, `BerryColors`, `BerryTextTheme`, bundled `Roboto` font family, and light/dark SVG icon assets.
- **Layouts:** `BerryMainLayout`, `BerryTwoColumnLayout`, `BerryThreeColumnLayout`, `BerryAsymmetricLayout`, `BerryFormLayout`, `BerryFormDialog`, `BerryAlertDialog`.
- **Navigation:** `BerryNavigation`, `BerryNavigationItem`, `BerryNavigationSubItem`, `BerryBreadCrumb`, `SpaLink`.
- **Data Display:** `BerryDataTable`, `BerryColumn`, `BerryRow`, `BerryPagination`, `BerryLineChart`, `BerrySmallCard`, `BerryMediumCard`, `BerryBox`, `BerryChip`.
- **Inputs & Feedback:** `BerryButton`, `BerryIconButton`, `BerryTextButton`, `BerryTextField`, `BerryTextFormField`, `BerryPasswordField`, `BerryAutoComplete`, `BerryCheckBox`, `BerryFilter`, `BerryMessenger`, `BerryMessage`.

## Installation

Add `berry_template` as a Git dependency in your `pubspec.yaml`:

```yaml
dependencies:
  berry_template:
    git:
      url: https://github.com/tiensd92/berry_template.git
      ref: main # or a release tag like v1.0.0
```

## Usage

```dart
import 'package:berry_template/berry_template.dart';
import 'package:flutter/material.dart';

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: BerryTheme.light(),
      darkTheme: BerryTheme.dark(),
      home: const Scaffold(
        body: Center(
          child: BerryText.title('Berry Admin CMS'),
        ),
      ),
    );
  }
}
```
