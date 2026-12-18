# 📱 Turkcell iOS Bootcamp — Homework & Projects Repository

This repository contains all weekly homework assignments, algorithm exercises, and final projects completed throughout the ~4.5-month iOS development bootcamp organized by **Turkcell Geleceği Yazanlar (TGY)**.

**Developer:** [Muharrem Köroğlu](https://github.com/muharremkoroglu)
**Bootcamp Period:** August – October 2025
**Tech Stack:** Swift, UIKit, SwiftUI, Xcode

---

## 📂 Table of Contents

- [Swift Playground Assignments](#-swift-playground-assignments)
- [Swift Script Assignment](#-swift-script-assignment)
- [SPM Libraries](#-spm-libraries)
- [App Projects](#-app-projects)
  - [Bip UI Clone](#bip-ui-clone)
  - [E-Devlet UI Clone](#e-devlet-ui-clone)
  - [Core Data](#core-data)
  - [Mon Sep 1 / Wed Sep 3](#mon-sep-1--wed-sep-3)
  - [Fitness Onboarding (Fri Aug 22)](#fitness-onboarding-fri-aug-22)
  - [Ticketly](#ticketly)
  - [Nova](#nova)
  - [VIPERMovie](#vipermovie)
  - [WordHive](#wordhive)

---

## 📓 Swift Playground Assignments

Algorithm and language exercises assigned each week, solved in Swift Playground files. Every file contains both **homework solutions** and **lecture notes** from that week's session.

| File | Topics Covered |
|---|---|
| `Wed Aug 6 – Fri Aug 8.playground` | Swift basics (String, Dictionary, Set, Tuple, Optional), Project Euler #1 & #2, Fibonacci even sum, largest prime factor |
| `Mon Aug 11.playground` | Array, Set & Dictionary operations, Exercism exercises (Lasagna, Wing's Quest, Freelancer Rates, Magician, Bird Watcher, Santa's Helper, Slice Sizing) |
| `Wed Aug 13.playground` | Closures, Enums, Protocols, Exercism exercises (Mixologist, High Score Board, Poetry Club, Lasagna Master, Windowing System, LogLevel, Squares, Gigasecond) |
| `Fri Aug 15.playground` | Extensions, Completion Handlers, `if let` / `guard let`, `try-try?-try!`, Exercism exercises (Leap Year, RNA Transcription, Space Age, Sum of Multiples, Bob, Resistor Color, Darts) |
| `Mon Aug 18.playground` | Generics, Class vs Struct (Reference/Value Type), Copy-on-Write, Static/Public, Project Euler (Palindrome Product, Smallest Multiple, 10001st Prime), Exercism (ETL, Armstrong, Grade School, Grains, Hamming, Diamond, Flatten Array, ISBN Verifier, Perfect Numbers, Phone Number, Protein Translation, Proverb, Triangle, Circular Buffer, Clock, Collatz Conjecture, High Scores, Binary Search, Bottle Song, Resistor Color Trio) |
| `Wed Aug 20.playground` | Protocol-Oriented Programming, Exercism (Isogram, List Ops, Nucleotide Count, Raindrops, Resistor Color Duo), Project Euler (Largest Product in Series, Special Pythagorean Triplet, Summation of Primes) |
| `Mon Aug 25.playground` | Advanced algorithms, Project Euler (Largest Product in Grid, Highly Divisible Triangular Number, Large Sum), Exercism (High Scores, Binary Search, Circular Buffer, Clock, Collatz, Diamond, Flatten Array, ISBN Verifier, Kindergarten Garden, Perfect Numbers, Phone Number, Protein Translation, Proverb, Queen Attack, Robot Name, Robot Simulator, Scrabble Score, Secret Handshake, Sieve, Strain, Sublist, Triangle, Bottle Song, Resistor Color Trio) |

---

## 📜 Swift Script Assignment

**`script.swift`** — A terminal script that fetches the latest tweets from two specified Twitter/X accounts using the Twitter API v2.

- REST API integration via `URLSession` and `Codable`
- Terminal I/O with `readLine()`
- JSON encoding & decoding
- File read/write with `FileManager`
- Bonus: simple Pomodoro timer and random password generator

---

## 📦 SPM Libraries

Three reusable Swift packages were developed during the bootcamp using Swift Package Manager.

### NetworkKit
A generic networking library featuring a protocol-based, type-safe endpoint definition system with built-in error handling.

### ImageDownloaderKit
A lightweight utility that provides async image downloading via a `UIImageView` extension.

### OnboardingKit
A fully customizable onboarding UI library supporting themes, page models, and background styles.

### VIPERMovieAPI
A dedicated API service layer for the VIPERMovie app, including DTOs and response models for fetching movie data.

---

## 📱 App Projects

---

### Bip UI Clone

A UIKit-based clone of **Bip**, Turkcell's messaging application.

**Technical highlights:**
- 5-tab navigation with `UITabBarController` (Chats, Calls, Status, Channels, More)
- MVVM architecture (ChatsViewModel, ChatDetailViewModel)
- Custom avatar creation screen with `UICollectionView`
- Custom `MessageBubbleCell` and empty state views
- Date formatting extensions

---

### E-Devlet UI Clone

A UIKit clone of the **E-Devlet** (Turkish e-government portal) main screen, built with Compositional Layout for a complex multi-section layout.

**Technical highlights:**
- `UICollectionView` Compositional Layout with 8 distinct section types (Welcome, Featured, Barcode, AtaM, Discover, Concept, List, Helper)
- Local data loaded from a JSON file via `Bundle+Extension`
- Protocol-driven cell design (`SectionCollectionViewCellProtocol`)
- Reusable section header and footer views

---

### Core Data

A food list app demonstrating fundamental CRUD operations with the CoreData framework.

**Technical highlights:**
- CoreData persistence (create, read, delete)
- Centralized data layer via a `DatabaseManager` singleton
- User notification system with `AlertManager`
- Empty state view

---

### Mon Sep 1 / Wed Sep 3

Mixed-assignment projects covering two separate session days:

**Mon Sep 1:**
- Custom 6-tab `UITabBarController` implementation
- `UITableView` with a fully custom cell
- Exercism / algorithm exercises

**Wed Sep 3:**
- Address identification screen (View + ViewController + Delegate pattern)
- Exercism exercises

---

### Fitness Onboarding (Fri Aug 22)

A multi-step fitness app onboarding and profile creation flow.

**Technical highlights:**
- 6-step registration flow: Greeting → Personal Info → Contact → Physical Info → Workout Goal → Completion
- Delegate pattern for data transfer between view controllers
- `Lottie` animations on welcome and completion screens
- `SwiftUI` + `UIViewRepresentable` bridge
- Custom UI components (CustomUIButton, CustomUITextField, CustomUILabel, CustomUIStackView)
- `UserInformationSharedViewModel` for shared app state
- Enums for blood type (Antigen / Rh factor), gender, and goal types

---

### Ticketly

A fully functional bus ticket purchasing simulation app — one of the most comprehensive mid-bootcamp projects, featuring the Coordinator pattern and CoreData persistence.

**Screens:**
1. **Onboarding** — App introduction slides
2. **Launch** — Splash screen
3. **Home** — Saved tickets list (fetched from CoreData)
4. **Bus Selection** — Available departures list
5. **Seat Selection** — Interactive seat map via CollectionView
6. **Passenger Details** — Per-seat passenger information form
7. **Ticket** — Final ticket confirmation view

**Technical highlights:**
- Coordinator pattern (`AppNavigationCoordinator`)
- CoreData for ticket persistence
- `MainSharedViewModel` for app-wide shared state
- `UITextField+Extension` for icon support
- Enums: BusType, GenderType, TripType, OnboardingType

---

### Nova

A space news and launch tracking app that fetches live data from **The Space Devs API**.

**Screens:**
- **Launch / Onboarding** — Animated splash and introduction screens
- **Home** — 5-section news feed with Compositional Layout (News, Upcoming Launch, Missions, Astronauts, Upcoming Events)
- **Upcoming Launches** — Full list of upcoming rocket launches
- **Launch Detail** — 7-section detail page (Overview, Mission, Rocket, Provider, Pad, Mission Path, Program)

**Technical highlights:**
- MVVM architecture + Coordinator pattern
- `NetworkKit` SPM package for all API requests
- CoreData for launch data caching
- Reusable layout system via `CompositionalLayoutManager`
- `ISO8601DateFormatter` and `DateComponentsFormatter` extensions
- Shared UI components: `LoadingSharedView`, `EmptySharedView`, `CardSharedView`

---

### VIPERMovie

A movie listing app built specifically to learn and apply the VIPER architecture pattern in practice.

**Screens:**
- **Home** — Movie grid list
- **Detail** — Selected movie detail page

**Technical highlights:**
- Full VIPER implementation (View, Interactor, Presenter, Entity, Router)
- `VIPERMovieAPI` custom SPM package for movie data
- Unit test and UI test files included
- Each module fully isolated in its own folder

---

### WordHive

The **final project** of the bootcamp — a modern English dictionary app. The most comprehensive and best-documented project in this repo, with its own dedicated README.

**Screens:**
- **Launch** — Animated splash screen
- **Home** — Word of the day, trending words, and commonly confused word pairs
- **Search** — Word search with the last 5 recent searches
- **Search Detail** — Full definitions, synonyms, antonyms, and audio pronunciation

**Technical highlights:**
- Full VIPER architecture
- `NetworkKit` SPM package
- Dictionary API & Datamuse API integration
- Audio pronunciation via `AVFoundation`
- `UserDefaults`-based search history
- Dependency injection via `DependencyContainerManager`
- Comprehensive Unit Test and UI Test coverage with full mock implementations

---

## 🛠 Technologies Used

| Category | Technologies |
|---|---|
| **Language** | Swift 6 |
| **UI Frameworks** | UIKit, SwiftUI |
| **Architecture Patterns** | MVC, MVVM, VIPER, Coordinator |
| **Local Persistence** | CoreData, UserDefaults |
| **Networking** | URLSession, async/await |
| **Package Manager** | Swift Package Manager (SPM) |
| **Animation** | Lottie |
| **Audio** | AVFoundation |
| **Testing** | XCTest (Unit & UI), Mock objects |
| **Tools** | Xcode, Git |

---

## 📈 Learning Journey

```
Week 1  (Aug 6–8)   → Swift fundamentals, algorithms, Exercism exercises
Week 2  (Aug 11)    → UIKit basics, TableView, CollectionView
Week 3  (Aug 13–15) → Closures, Protocols, Extensions, Generics
Week 4  (Aug 18–20) → MVVM, API integration, Coordinator pattern
Week 5  (Aug 22–25) → CoreData, TabBar, custom UI components
Week 6  (Sep 1–3)   → VIPER architecture, SPM library development
Week 7+ (Oct)       → Final project (WordHive), Unit & UI Testing
```

---

## 🤝 Connect with Me

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/muharremkoroglu/)
[![Email](https://img.shields.io/badge/Email-0078D4?style=for-the-badge&logo=microsoft-outlook&logoColor=white)](mailto:muharrem.koroglu@outlook.com)

---

*This repository was created for educational purposes as part of the Turkcell Geleceği Yazanlar iOS Bootcamp.*
