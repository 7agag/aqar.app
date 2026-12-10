<div align="center">
  <img src="screenshots/aqar.webp" alt="AQAR — Explore, Compare, Rent" width="420" />
  <h1>AQAR — Peer-to-Peer (C2C) Real Estate Mobile App</h1>
  <p>
    A production-grade C2C real estate marketplace built with <strong>Flutter</strong>, enabling direct property sales and rentals between owners, buyers, and tenants with verified onboarding, automated lease lifecycles, bilingual AI discovery, and integrated wallet payments.
  </p>
</div>

---

## Why AQAR?

Traditional real estate platforms suffer from middleman fees, unverified listings, fragmented lease tracking, and poor bilingual experiences. **AQAR** solves this on mobile by unifying:
- **Direct C2C Transactions:** Zero-intermediary communication, purchase requests, and rental workflows directly between verified property owners and seekers.
- **Trust & Compliance:** Mandatory 3–10 photo rules, National ID/Passport verification, and ownership proof checks built directly into the listing wizard.
- **End-to-End Lifecycle:** Everything from spatial map search and AI property matching to active lease management, billing cycles, and EGP wallet withdrawals happens inside one app.

---

## Core Features & User Flows

### 1. Smart Property Discovery, Spatial Search & Advanced Filtering
<p align="center">
  <img src="screenshots/AQAR_Property_Discovery_and_Filtering.webp" alt="AQAR Smart Property Discovery & Advanced Filtering" width="88%" />
</p>

- **Dedicated Buy & Rent Feeds:** Instant mode switching with live property counts, sponsored property carousels, and location-aware nearby recommendations.
- **Granular Multi-Criteria Filtering:** Filter by city/neighborhood, rental duration (`All`, `Daily`, `Monthly`), dynamic price range slider, bedroom/bathroom counts, and unit area (`sqft`), with real-time result counts and sorting (`Newest`, price).
- **Interactive Map & Wishlist:** Spatial property browsing powered by OpenStreetMap (`flutter_map`) with reverse geocoding alongside persistent saved favorites.

---

### 2. Guided 5-Step Property Listing Wizard & Document Verification
<p align="center">
  <img src="screenshots/AQAR_Property_Listing_Wizard_and_Verification.webp" alt="AQAR Guided Property Listing Wizard & Document Verification" width="88%" />
</p>

- **Step-by-Step State-Preserving Wizard:** Guides owners smoothly across **Basic Details** (title, description, `For Rent` / `For Sale`, price, `m²` size, bedrooms, beds, bathrooms, furnished toggle), **Media**, **Listing Plan**, **Map Pin**, and **Verification Docs**.
- **Quality-Enforced Media Upload:** Built-in photography tips and strict validation (minimum 3, maximum 10 photos) to ensure high-converting listings.
- **Tiered Visibility Plans & Privacy-First KYC:** Owners choose 1, 3, or 6-month exposure plans and upload encrypted National ID/Passport + Ownership Proof (contract or utility bill) with clear privacy guarantees that documents are permanently deleted after verification.

---

### 3. Role-Aware Property Details & Financial Calculators
<p align="center">
  <img src="screenshots/AQAR_Role_Aware_Property_Details.webp" alt="AQAR Role-Aware Property Details" width="88%" />
</p>

- **Context-Aware Dynamic UI:** Automatically adapts badges, status cards, and primary CTAs based on the viewer's exact relationship to the property:
  - **Prospective Buyer / Renter:** Displays owner profile & rating, location pin, room/area breakdown, installment & rental cost calculators, and instant `Chat with Owner` or `Send Rent Request` actions.
  - **Active / Upcoming Lease Participant:** Surfaces an inline `Upcoming Lease` status card with contract dates and switches CTAs to `Message the Renter` and `View Lease`.

---

### 4. Dual-Role Lease Management & Automated Invoicing
<p align="center">
  <img src="screenshots/AQAR_Lease_Management_and_Invoicing.webp" alt="AQAR Dual-Role Lease Management & Automated Invoicing" width="88%" />
</p>

- **Unified Renter & Owner Switcher:** A single interface (`As Renter` / `As Owner`) to track `ACTIVE`, `UPCOMING`, and `EXPIRED` lease contracts without switching accounts.
- **Complete Billing Transparency:** Dedicated **Lease Details** view displaying property preview, status pill, renting cadence (`DAY` / `MONTH`), tenant info, check-in/check-out dates, next billing date, and fixed EGP rate.

---

### 5. Bilingual Chat, AI Property Assistant & Digital Wallet
<p align="center">
  <img src="screenshots/AQAR_Messages_AI_Assistant_and_Wallet.webp" alt="AQAR In-App Messages, AI Assistant & Wallet Management" width="88%" />
</p>

- **Real-Time Bilingual Messaging:** Instant Arabic & English conversations between owners and prospects with unread message badges, timestamps, and read indicators.
- **Aqar AI Assistant:** Conversational property discovery powered by AI that understands natural-language prompts in both English and Arabic and renders interactive, tappable property recommendation cards inside the chat stream.
- **Integrated EGP Wallet & Native Payments:** Tracks live balance in `ج.م` (EGP), supports fund withdrawals, logs categorized ledger history (`rent_monthly`, `deposit`, `subscription`), and processes listing/sponsorship payments via a native **Kotlin** payment gateway bridge.

---

## Mobile Architecture & Engineering Decisions

### Clean Architecture & Feature-First Modularity
The codebase is engineered around **Clean Architecture** divided into **19 self-contained feature modules** (`ai`, `auth`, `chat`, `favorite`, `invoice`, `lease`, `map`, `notifications`, `onboarding`, `payment`, `property`, `purchase_request`, `rent_request`, `review`, `settings`, `splash`, `sponsor`, `subscription`, `about`/`help`), each strictly separated into:
- **Presentation Layer:** `Bloc` / `Cubit` state management + responsive UI widgets.
- **Domain Layer:** Pure Dart entities, repository contracts, and single-responsibility use cases.
- **Data Layer:** Remote data sources (`Dio`), `json_serializable` DTO models, and repository implementations with centralized failure mapping.

### Engineering Highlights
- **Predictable State Handling:** Every asynchronous flow models explicit `Loading`, `Loaded`, `Empty`, and `Error` states—eliminating unhandled UI edge cases.
- **Compile-Time Dependency Injection:** Automated service locator registration using `GetIt` + `Injectable` (`injection_container.dart`).
- **Type-Safe Declarative Routing:** Deep-link-ready navigation and route guards powered by `GoRouter`.
- **True Bilingual UX (RTL & LTR):** Seamless switching between **Arabic (RTL)** and **English (LTR)** alongside **Light & Dark** themes without layout overflow or clipped typography.
- **Production Readiness & DevOps:**
  - **Crash & Performance Monitoring:** Integrated **Sentry** error tracking for real-time exception diagnostics.
  - **Dynamic Configuration & OTA:** **Firebase Remote Config** for remote feature toggles and **Shorebird** for instant over-the-air Dart patch delivery.
  - **Automated CI/CD:** GitHub Actions pipeline (`.github/workflows/build-apk.yml`) compiling and packaging release Android APKs automatically.

---

## Flutter Tech Stack

| Category | Technologies |
| :--- | :--- |
| **Framework & Language** | Flutter `3.44+`, Dart |
| **Architecture & DI** | Clean Architecture, `GetIt`, `Injectable` |
| **State Management** | `flutter_bloc` (`Bloc` & `Cubit`), `Equatable` |
| **Navigation & Networking** | `GoRouter`, `Dio`, `json_serializable` |
| **Maps & Native Bridge** | `flutter_map` (OpenStreetMap), Geocoding, Native **Kotlin** Payment SDK |


---

<div align="center">
  <h3>Built by Youssef Ali Hagag</h3>
  <p>Flutter Software Engineer</p>
  <a href="https://youssefhagag.is-a.dev">
    <img src="https://img.shields.io/badge/Portfolio-youssefhagag.is--a.dev-161B22?style=for-the-badge&logo=vercel&logoColor=E5C158" alt="Portfolio" />
  </a>
  &nbsp;
  <a href="https://github.com/7agag">
    <img src="https://img.shields.io/badge/GitHub-7agag-161B22?style=for-the-badge&logo=github&logoColor=E5C158" alt="GitHub" />
  </a>
  &nbsp;
  <a href="https://www.linkedin.com/in/youssef-7agag">
    <img src="https://img.shields.io/badge/LinkedIn-youssef--7agag-161B22?style=for-the-badge&logo=linkedin&logoColor=E5C158" alt="LinkedIn" />
  </a>
</div>
