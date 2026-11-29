# 🍽️ Meals App

A Flutter app for browsing meal recipes by category, filtering them by dietary preferences, and saving favorites. Built with **Riverpod** for state management and a clean, layered project structure.

<!-- Add screenshots or a GIF demo here. This is the single most effective thing you can do for the README. -->
<!--
<p align="center">
  <img src="screenshots/demo.gif" width="300" alt="Meals App demo" />
</p>
-->

## ✨ Features

- **Browse by category**: 10 categories (Italian, Quick & Easy, Asian, etc.) shown in an animated grid
- **Meal list**: image, duration, complexity and affordability at a glance
- **Meal details**: ingredients and step-by-step instructions, with a `Hero` image transition
- **Favorites**: add or remove meals with an animated star icon and snackbar feedback
- **Dietary filters**: Gluten-free, Lactose-free, Vegan and Vegetarian, applied app-wide in real time
- **Navigation**: bottom tab bar (Categories / Favorites) plus a side drawer
- **Dark Material 3 theme** with Google Fonts (Lato)

## 🧠 Technical Highlights

| Topic | Implementation |
|---|---|
| State management | `flutter_riverpod`: `StateNotifierProvider` for favorites and filters |
| Derived state | `Provider` that watches the meals and filter providers and computes the filtered list automatically |
| Animations | Implicit (`AnimatedSwitcher`) and explicit (`AnimationController` + `SlideTransition`) animations, plus `Hero` |
| Immutability | State is replaced rather than mutated (`state = [...state, meal]`) |
| Image loading | `FadeInImage` with `transparent_image` for smooth network image loading |
| UI | Material 3, `ColorScheme.fromSeed`, custom reusable widgets |

## 🗂️ Project Structure

```
lib/
├── data/
│   └── dummy_data.dart          # Categories and meals
├── models/
│   ├── category.dart
│   └── meal.dart
├── providers/
│   ├── favorites_provider.dart  # Favorite meals state
│   ├── filters_provider.dart    # Filter state + filtered meals
│   └── meal_provider.dart       # Meal data source
├── screens/
│   ├── tabs.dart                # Root screen (tabs + drawer)
│   ├── categories.dart
│   ├── meals.dart
│   ├── meal_details.dart
│   └── filters.dart
├── widgets/
│   ├── category_grid_item.dart
│   ├── main_drawer.dart
│   ├── meal_item.dart
│   └── meal_item_trait.dart
└── main.dart
```

## 🚀 Getting Started

**Requirements:** Flutter SDK 3.x and an emulator or physical device.

```bash
# 1. Clone the repository
git clone https://github.com/<your-username>/meals_app.git
cd meals_app

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

## 📦 Dependencies

- [`flutter_riverpod`](https://pub.dev/packages/flutter_riverpod): state management
- [`google_fonts`](https://pub.dev/packages/google_fonts): typography
- [`transparent_image`](https://pub.dev/packages/transparent_image): image placeholder

## 🛣️ Learning project

- [ ] This project was built as part of my Flutter learning journey.

## 👤 Author

**Berkay Gül**
[LinkedIn](https://www.linkedin.com/in/berkay-g%C3%BCl-153442308/) · [GitHub](https://github.com/Berkay-gul)
