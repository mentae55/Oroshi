# 🍣 Oroshi - Sushi Delivery App

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

*Your premium sushi experience, delivered fresh to your door*

[Features](#-features) • [Screenshots](#-screenshots) • [Getting Started](#-getting-started) • [Architecture](#-architecture) • [Contact](#-contact)

</div>

---

## 🌟 About

**Oroshi** is a beautifully crafted sushi delivery mobile application built with Flutter. It offers users a seamless experience to explore, order, and enjoy authentic Japanese cuisine from the comfort of their homes.

> The name "Oroshi" (おろし) reflects the Japanese art of preparation and freshness - core values of our sushi delivery experience.

## ✨ Features

### 🏠 **Home Screen**
- **Smart Location Tracking** - Real-time delivery address with quick location change
- **Intelligent Search** - Find your favorite sushi, rolls, and sashimi instantly
- **Voice Search** - Hands-free ordering with integrated voice input
- **Category Explorer** - Browse through Nigiri, Sashimi, Bento, and Maki collections
- **Restaurant Discovery** - Explore top-rated sushi restaurants with ratings and delivery times

### 🍱 **Restaurant Details**
- **Rich Restaurant Profiles** - Complete information including ratings, reviews, and price range
- **Interactive Menu Categories** - Easy navigation between Nigiri, Sashimi, Maki, Temaki, and Bento
- **Live Cart Management** - Add/remove items with real-time price calculation
- **Visual Menu Cards** - High-quality food imagery with clear pricing
- **Smart Favorites** - Save your favorite restaurants for quick access

### 🎨 **Design Excellence**
- **Modern UI/UX** - Clean, intuitive interface with smooth animations
- **Custom Bottom Navigation** - Animated tab indicator with elegant transitions
- **Responsive Design** - Perfect adaptation to different screen sizes using ScreenUtil
- **Consistent Theming** - Carefully curated color palette and typography
- **Glassmorphism Effects** - Contemporary card designs with subtle shadows

### 🔧 **Technical Highlights**
- **Modular Architecture** - Clean separation of concerns with organized folder structure
- **Custom Widgets** - Reusable components for consistent UI across the app
- **SVG Support** - Crisp vector icons and graphics
- **Type-Safe Assets** - Centralized asset management preventing runtime errors
- **Edge-to-Edge Design** - Immersive full-screen experience

## 📱 Screenshots

```
🏠 Home Screen          🍣 Restaurant Details     🛒 Menu Selection
┌─────────────┐        ┌─────────────┐          ┌─────────────┐
│  📍 Location │        │   🖼️ Hero   │          │ Category    │
│  🔍 Search   │        │   ⭐ 4.8    │          │ Tabs        │
│  🍱 Category │        │   Tags      │          │ ┌─────────┐ │
│  🏪 Explore  │        │ ─────────── │          │ │ 🍣 Item │ │
│  Restaurants │        │  Menu Grid  │          │ │ + Add   │ │
└─────────────┘        └─────────────┘          └─────────────┘
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/oroshi.git
cd oroshi
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

## 📦 Dependencies

```yaml
dependencies:
  flutter_screenutil: ^5.9.0      # Responsive UI
  google_fonts: ^6.1.0             # Custom typography
  flutter_svg: ^2.0.9              # SVG rendering
```

## 🏗️ Architecture

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_sizes.dart          # Responsive sizing system
│   │   ├── app_style.dart          # Typography & text styles
│   │   ├── assets_constants.dart   # Asset path management
│   │   └── color_constants.dart    # Color palette
│   │
│   └── widgets/
│       ├── custom_card.dart                    # Category cards
│       ├── custom_food_card.dart               # Restaurant cards
│       ├── custom_card_nigiri.dart             # Menu item cards
│       └── custom_naviagtion_bottom_bar.dart   # Bottom navigation
│
├── screens/
│   ├── splash_screen.dart          # App launch screen
│   ├── main_screen.dart            # Navigation controller
│   ├── home_screen.dart            # Main home interface
│   ├── details_screen.dart         # Restaurant details
│   ├── menu_screen.dart            # Menu browser
│   ├── orders_screen.dart          # Order history
│   └── profile_screen.dart         # User profile
│
└── main.dart                       # App entry point
```

## 🎨 Design System

### Color Palette
- **Primary Orange:** `#FE643B` - Brand accent color
- **Black:** `#000000` - Primary text
- **White:** `#FFFFFF` - Backgrounds
- **Grey:** `#8E8E93` - Secondary text
- **Light Grey:** `#F7F8FA` - Card backgrounds
- **Light Orange:** `#FFEFE3` - Accent backgrounds

### Typography
- **Inter Font Family** - Modern, readable, professional
- Font sizes: 10sp, 12sp, 14sp, 16sp, 20sp
- Weights: Regular (400), Semi-Bold (600)

## 🛠️ Key Components

### Custom Widgets

**CustomBottomNavBar**
- Animated tab indicator
- Smooth transitions
- SVG icon support
- Active/inactive states

**FoodCard**
- Restaurant preview
- Rating display
- Delivery time
- Favorite toggle

**NigiriCard**
- Menu item display
- Price information
- Add/remove actions
- Dynamic cart updates

## 📈 Future Enhancements

- [ ] User authentication & profiles
- [ ] Real-time order tracking
- [ ] Payment gateway integration
- [ ] Push notifications
- [ ] Order history & reordering
- [ ] Restaurant reviews & ratings
- [ ] Loyalty program
- [ ] Multi-language support

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

<div align="center">

**Made with ❤️ and 🍣**

⭐ Star this repo if you find it helpful!

</div>
