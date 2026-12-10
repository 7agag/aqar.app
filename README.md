# 🏠 AQAR — C2C Real Estate & Property Management Platform

**AQAR** is a full-featured, cross-platform C2C real estate marketplace built with **Flutter** and powered by an **ASP.NET Core** backend. Designed for the Egyptian real estate market, AQAR bridges the gap between property owners, buyers, and renters—handling everything from AI-assisted property discovery to lease management, invoicing, and in-app wallet payouts.

---

## ✨ Key Features

- **Dual-Role Marketplace (Owner & Renter/Buyer):** Switch seamlessly between browsing properties to buy/rent and managing your own listed properties, incoming requests, and active leases.
- **AI Property Assistant (`Aqar Assistant`):** Built-in conversational AI assistant that recommends matching properties with interactive, clickable property cards inside the chat thread.
- **Advanced Search & Filtering:** Filter listings by transaction type (`Buy` / `Rent`), rental duration (`Daily` / `Monthly`), location, price range, area ($\text{m}^2$), bedrooms, and bathrooms.
- **End-to-End Lease & Invoice Tracking:**
  - Track rental requests (`Pending`, `Accepted`, `Payment Pending`).
  - Manage `Active`, `Upcoming`, and `Expired` leases from both renter and owner perspectives.
  - Automated invoice tracking (`Paid`, `Pending`, `Late`) with due dates and billing cycles.
- **In-App Digital Wallet:** Real-time balance tracking, categorized transaction history (monthly rent deposits, subscriptions, withdrawals), and mobile wallet withdrawal support.
- **5-Step Property Listing Wizard:** Guided onboarding for new listings covering basic specs, media uploads, tiered listing plans (free for rentals, duration-based plans for sales), interactive map pinpointing, and secure document verification (National ID & Ownership Proof).
- **Real-Time Messaging & Notifications:** Direct owner-to-renter chat threads and instant status alerts.
- **Offline-Resilient Demo Mode (`Mock Data`):** Built-in `Preview with demo data` mode allowing full end-to-end UI walkthroughs and testing without requiring a live backend connection.

---

## 🏗️ Architecture & Tech Stack

### Mobile Frontend (Flutter)
- **Framework:** Flutter & Dart
- **Architecture:** Feature-first **Clean Architecture** (Presentation, Domain, Data layers) for strict separation of concerns and testability.
- **State Management:** **BLoC / Cubit** (`flutter_bloc`) for predictable, event-driven UI states (`Loading`, `Loaded`, `Empty`, `Error`).
- **Networking & Serialization:** **Dio** (with interceptors for auth tokens & error handling) + `json_serializable`.
- **Navigation & DI:** **GoRouter** for declarative routing & **GetIt** for dependency injection.
- **Localization & Theming:** Full bilingual support (**Arabic RTL** & **English LTR**) and clean **Light/Dark** theme adaptation.

### Backend & Infrastructure
- **API & Services:** **ASP.NET Core** Web API, Entity Framework Core, LINQ, and **SQL Server**.
- **CI/CD:** Automated release APK builds via **GitHub Actions**.

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (`3.44+`)
- Dart SDK
- Java JDK 17 (for Android builds)

### Installation & Running
```bash
# 1. Clone the repository
git clone [https://github.com/7agag/aqar-mobile.git](https://github.com/7agag/aqar-mobile.git)
cd aqar-mobile

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
