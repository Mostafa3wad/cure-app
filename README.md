<div align="center">
  <img src="screenshots/app-logo.png" alt="Cure Logo" width="120"/>

  # Cure — Doctor Booking App

  **A full-featured telemedicine & doctor booking platform built with Flutter**

  [![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)](https://dart.dev)
  [![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

  [📱 Download APK](https://drive.google.com/file/d/1Aftjva0HlmHEoprVe2AGt5h61AJTyh-d/view?pli=1) &nbsp;|&nbsp;
  [🎨 Figma Design](https://www.figma.com/design/Qud3GhzxPyvwm8S5MX8WGm/Cure?node-id=403-935&t=73Bc8n09bazuYn0P-0)

</div>

---

## Overview

**Cure** is a comprehensive mobile application that connects patients with doctors. It enables users to discover specialists by category or location, book appointments, chat in real time with their doctors, manage payments, and track their health journey — all from one place.

The app is built with a production-grade clean architecture using Flutter, backed by an ASP.NET REST API with real-time SignalR communication.

---

## Screenshots

<div align="center">
  <table>
    <tr>
      <td align="center">
        <img src="screenshots/Hero.png" width="200" alt="Hero Screen"/><br/>
        <b>Hero / Onboarding</b>
      </td>
      <td align="center">
        <img src="screenshots/Home.png" width="200" alt="Home Screen"/><br/>
        <b>Home</b>
      </td>
      <td align="center">
        <img src="screenshots/Doctor Details.png" width="200" alt="Doctor Details"/><br/>
        <b>Doctor Details</b>
      </td>
    </tr>
    <tr>
      <td align="center">
        <img src="screenshots/The Map.png" width="200" alt="Map Screen"/><br/>
        <b>Nearby Doctors Map</b>
      </td>
      <td align="center">
        <img src="screenshots/Chat.png" width="200" alt="Chat List"/><br/>
        <b>Chat List</b>
      </td>
      <td align="center">
        <img src="screenshots/Chatpage.png" width="200" alt="Chat Page"/><br/>
        <b>Chat</b>
      </td>
    </tr>
    <tr>
      <td align="center" colspan="3">
        <img src="screenshots/Favorite.png" width="200" alt="Favorites"/><br/>
        <b>Favourite Doctors</b>
      </td>
    </tr>
  </table>
</div>

---

## Features

### Authentication
- Phone number login with **OTP verification**
- **Google Sign-In** integration
- Secure token management with automatic refresh (JWT)

### Doctor Discovery
- Browse doctors by **medical specialty** (cardiology, dermatology, etc.)
- **Search** by doctor name or specialty
- Filter and sort by rating, availability, and distance
- View full doctor profiles including bio, reviews, and available slots

### Appointment Booking
- Select from real-time available **time slots**
- View and manage upcoming / past appointments
- **Cancel or reschedule** appointments
- Appointment status tracking (pending, confirmed, cancelled)

### Real-time Chat
- Instant messaging with doctors via **SignalR WebSocket**
- Chat list with unread message badges
- Auto-reconnect on network drops
- Message history with local caching

### Interactive Map
- Discover the **nearest doctors** on an interactive map
- GPS-based location detection
- Navigate to doctor clinic directly from the map

### Payments
- Multiple payment methods: **Visa, Mastercard, PayPal, Apple Pay**
- Saved credit card management
- Secure payment processing

### Reviews & Ratings
- View **paginated doctor reviews** with star ratings
- Submit your own reviews after appointments
- Average rating display with visual bar breakdown

### Notifications
- Real-time **push notifications** for appointments and messages
- Notification history with mark-as-read support

### Favourites
- Save preferred doctors to a **favourites list**
- Quick access to booking from the favourites tab

### Profile & Settings
- Edit personal profile and profile picture
- Manage notification preferences
- View FAQs and Privacy Policy
- Account settings and logout

---

## Architecture

Cure follows **Clean Architecture** principles with a strict separation of concerns across three layers per feature:

```
lib/
├── core/                    # Shared infrastructure
│   ├── bloc/                # Global BLoC logic
│   ├── constants/           # Route names, app-wide constants
│   ├── di/                  # Dependency injection (GetIt + Injectable)
│   ├── error/               # Exception & failure types
│   ├── helpers/             # Location, notification, image, storage helpers
│   ├── models/              # UserModel (Hive-persisted)
│   ├── network/             # Dio client, API endpoints, interceptors
│   ├── routing/             # Named route generation
│   ├── theme/               # Colors, text styles, app theme
│   └── widgets/             # Reusable UI components
│
└── features/                # Feature modules
    ├── auth/                # Login, register, OTP
    ├── booking/             # Appointment booking & management
    ├── center_home/         # Bottom navigation hub
    ├── chat/                # Real-time messaging
    ├── Doctors/             # Doctor list & details
    ├── Favorite/            # Saved doctors
    ├── Home/                # Home tab (specialties, nearby doctors)
    ├── map/                 # GPS map for doctor discovery
    ├── notifications/       # Push notification management
    ├── onboarding/          # First-launch onboarding
    ├── payment/             # Payment methods & processing
    ├── profile/             # User profile & settings
    ├── review/              # Doctor reviews & ratings
    ├── search/              # Search doctors & specialties
    └── settings/            # App-wide settings
```

Each feature is structured as:

```
feature/
├── domain/          # Entities, repository interfaces, use cases
├── data/            # Models, repository implementations, remote data sources
└── presentation/    # Pages, widgets, cubits, states
```

---

## State Management

The app uses **Flutter BLoC / Cubit** throughout:

| Cubit | Scope | Responsibility |
|---|---|---|
| `AuthCubit` | Global | Login, register, logout, token refresh |
| `FavoriteCubit` | Global | Toggle and sync favourite doctors |
| `HomeCubit` | Feature | Specialties, nearby doctors |
| `DoctorsCubit` | Feature | Doctor list, filtering, pagination |
| `BookingCubit` | Feature | Appointment creation, cancellation, rescheduling |
| `ChatCubit` | Feature | Real-time messages, chat list, caching |
| `PaymentCubit` | Feature | Payment methods, card management |
| `MapCubit` | Feature | GPS location, nearby doctors on map |
| `NotificationsCubit` | Feature | Notification fetching & read status |
| `ProfileCubit` | Feature | Profile updates, FAQs, policies |
| `SearchCubit` | Feature | Doctor & specialty search |
| `ReviewsCubit` | Feature | Paginated reviews |

---

## Tech Stack

### Core
| Package | Purpose |
|---|---|
| `flutter_bloc` | State management (BLoC/Cubit pattern) |
| `get_it` + `injectable` | Dependency injection |
| `dartz` | Functional error handling (`Either`) |
| `equatable` | Value equality for state comparison |

### Networking & Real-time
| Package | Purpose |
|---|---|
| `dio` | HTTP client with interceptors |
| `signalr_core` | WebSocket real-time chat (SignalR hub) |
| `internet_connection_checker` | Connectivity detection |

### Local Storage
| Package | Purpose |
|---|---|
| `hive` + `hive_flutter` | Encrypted local database |
| `flutter_secure_storage` | Secure key storage |

### UI
| Package | Purpose |
|---|---|
| `flutter_screenutil` | Responsive sizing |
| `flutter_svg` | SVG assets |
| `cached_network_image` | Image loading & caching |
| `lottie` | JSON-based animations |
| `shimmer` | Loading skeleton placeholders |
| `flutter_rating_bar` | Star rating widget |
| `stylish_bottom_bar` | Bottom navigation bar |
| `smooth_page_indicator` | Onboarding page dots |
| `easy_date_timeline` | Horizontal date picker |
| `table_calendar` | Full calendar widget |
| `pinput` | OTP input field |
| `readmore` | Expandable text |
| `u_credit_card` | Credit card UI widget |

### Maps & Location
| Package | Purpose |
|---|---|
| `flutter_map` | Interactive map rendering |
| `geolocator` | GPS coordinate access |
| `location` | Real-time location tracking |
| `latlong2` | Lat/long coordinate model |

### Auth & Device
| Package | Purpose |
|---|---|
| `google_sign_in` | Google OAuth |
| `permission_handler` | Runtime permission requests |
| `image_picker` + `image_cropper` | Profile photo selection |
| `flutter_local_notifications` | Local push notifications |

---

## Getting Started

### Prerequisites
- Flutter SDK `^3.9.2`
- Dart SDK `^3.9.2`
- Android Studio / Xcode (for device/emulator)

### Setup

```bash
# Clone the repository
git clone https://github.com/Hazem584/cure_app.git
cd cure_app

# Install dependencies
flutter pub get

# Run code generation (DI + Hive adapters)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

### Environment Variables

Create a `.env` file in the project root:

```env
BASE_URL=https://cure-doctor-booking.runasp.net/
```

---

## API

The app communicates with a custom **ASP.NET** backend hosted at `https://cure-doctor-booking.runasp.net/`.

Key endpoint groups:

- `/api/Auth` — Authentication (login, register, OTP, Google)
- `/api/Doctors` — Doctor listings and details
- `/api/Bookings` — Appointment management
- `/api/Chat` + `ChatHub` — Messaging (REST + SignalR WebSocket)
- `/api/Payments` — Payment method management
- `/api/Profile` — User profile and preferences
- `/api/Notifications` — Push notification history
- `/api/Search` — Doctor/specialty search
- `/api/Reviews` — Doctor review submission and listing

HTTP requests use Bearer token authentication with automatic **token refresh** on `401` responses, handled transparently by a Dio interceptor with a synchronization lock to prevent race conditions.

---

## Team

This app was built collaboratively by:

| Name | GitHub |
|---|---|
| Mostafa Awad | [@Hazem584](https://github.com/Hazem584) |
| Omar | [@omar20800](https://github.com/omar20800) |
| Ola Mohammed | [@OlaMohammed22](https://github.com/OlaMohammed22) |
| Omar Sdowek | [@OmarSdowek](https://github.com/OmarSdowek) |

---

## Design

The full UI/UX design is available on Figma:

[**View Figma Design**](https://www.figma.com/design/Qud3GhzxPyvwm8S5MX8WGm/Cure?node-id=403-935&t=73Bc8n09bazuYn0P-0)

---

## Download

[**Download APK (Android)**](https://drive.google.com/file/d/1Aftjva0HlmHEoprVe2AGt5h61AJTyh-d/view?pli=1)

---

<div align="center">
  Made with ❤️ using Flutter
</div>
