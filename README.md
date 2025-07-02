# GrandeTech Landing Page

A professional, modern Flutter landing page for a tech startup. Built with beautiful animations, responsive design, and clean architecture.

## Features

- 🎨 **Modern Design**: Clean, professional UI with Material Design 3
- ✨ **Smooth Animations**: Staggered animations and typewriter effects
- 📱 **Responsive**: Works perfectly on all screen sizes
- 🚀 **Fast Performance**: Optimized for smooth scrolling and interactions
- 🎯 **Conversion Focused**: Clear call-to-action buttons and compelling copy
- 🔧 **Easy to Customize**: Modular widget architecture

## Sections

1. **Navigation Bar** - Clean navigation with logo and CTA button
2. **Hero Section** - Compelling headline with animated text and visual elements
3. **Features Section** - Showcase of key product features with icons
4. **About Section** - Company information with statistics
5. **Testimonials** - Customer reviews and ratings
6. **Contact Section** - Call-to-action for trial signup
7. **Footer** - Links and company information

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd grandetech_landing
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### For Web Deployment

```bash
flutter build web
```

The built files will be in `build/web/` directory, ready for deployment.

## Customization

### Colors
The app uses a blue color scheme. To change colors, update the `ColorScheme` in `lib/main.dart`:

```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xFF2563EB), // Change this color
  brightness: Brightness.light,
),
```

### Content
- Update text content in `lib/screens/landing_page.dart`
- Modify feature cards in the `_buildFeaturesSection()` method
- Update testimonials in the `_buildTestimonialsSection()` method

### Images
- Add your images to `assets/images/` directory
- Update image paths in the code
- For the about section image, replace the Unsplash URL with your own image

### Branding
- Replace "GrandeTech" with your company name
- Update the logo icon in the navigation bar
- Modify the color scheme to match your brand

## Dependencies

- `google_fonts`: For beautiful typography
- `animated_text_kit`: For typewriter animations
- `flutter_staggered_animations`: For smooth scroll animations
- `flutter_svg`: For SVG icon support
- `url_launcher`: For external link handling

## Project Structure

```
lib/
├── main.dart              # App entry point
├── screens/
│   └── landing_page.dart  # Main landing page
└── widgets/
    ├── feature_card.dart  # Feature display widget
    ├── testimonial_card.dart # Customer review widget
    └── cta_button.dart    # Call-to-action button
```

## Deployment

### Web
1. Build the web version: `flutter build web`
2. Deploy the `build/web/` folder to your hosting service

### Mobile
1. Build for Android: `flutter build apk`
2. Build for iOS: `flutter build ios`

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support or questions, please open an issue in the repository. 