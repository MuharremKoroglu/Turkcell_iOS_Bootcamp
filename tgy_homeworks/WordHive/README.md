# WordHive 📚

WordHive is a modern iOS dictionary application built with UIKit and the VIPER architecture pattern. The app provides comprehensive word definitions, pronunciations, synonyms, antonyms, and helps users discover trending words and commonly confused word pairs.

## Features

### 🏠 Home Screen
- **Today's Word**: Displays a randomly selected word with its definition, phonetic information, and audio pronunciation
- **Trending Words**: Shows related trending words based on the day's featured word
- **Confused Words**: Highlights commonly confused homophones (e.g., "right" vs "write", "see" vs "sea") with their definitions side-by-side
- **Audio Pronunciation**: Tap the audio button to hear the correct pronunciation of any word

### 🔍 Search Functionality
- **Word Search**: Search for any word to get detailed definitions, meanings, and examples
- **Recent Searches**: Automatically saves the last 5 searched words for quick access
- **Smart Search**: Real-time search with keyboard dismissal gesture

### 📖 Search Detail Screen
- **Comprehensive Definitions**: View multiple meanings, parts of speech, definitions, and example sentences
- **Synonyms & Antonyms**: Discover related words with similarity scores
- **Audio Support**: Listen to pronunciations for all displayed words
- **Filtered Views**: Navigate through different parts of speech and meanings

### 🎨 User Experience
- **Modern UI**: Clean, intuitive interface with custom color scheme (Soft Honey, Porcelain White, Obsidian Gray)
- **Loading States**: Smooth loading indicators during data fetching
- **Error Handling**: User-friendly error messages with empty state views
- **Launch Screen**: Elegant splash screen with app branding

## Architecture

WordHive follows the **VIPER** (View, Interactor, Presenter, Entity, Router) architectural pattern, ensuring clean separation of concerns and testability.

### VIPER Components

- **View**: Displays UI and sends user actions to the Presenter
- **Interactor**: Contains business logic and data fetching
- **Presenter**: Handles view logic and coordinates between View and Interactor
- **Entity**: Data models and business objects
- **Router**: Handles navigation between modules

### Project Structure

```
WordHive/
├── App/                          # App lifecycle (AppDelegate, SceneDelegate)
├── Core/
│   ├── Models/                   # Data models (WordModel, ScoredWordModel)
│   ├── Service/                  # Business services
│   │   ├── RequestService.swift  # Network request definitions
│   │   ├── AudioService.swift    # Audio playback service
│   │   └── RecentSearchesService.swift  # UserDefaults-based storage
│   ├── Shared/                   # Reusable UI components
│   │   ├── LoadingSharedView.swift
│   │   ├── EmptySharedView.swift
│   │   ├── CardSharedView.swift
│   │   └── AudioSharedButton.swift
│   └── Utilities/
│       ├── Constants/           # App constants
│       ├── Enums/                # Custom enumerations
│       ├── Extensions/           # Swift extensions
│       └── Managers/             # Utility managers
│           ├── DependencyContainerManager.swift
│           └── CompositionalLayoutManager.swift
└── Modules/
    ├── Base/
    │   └── BaseViewController.swift  # Base class for shared loading/error views
    ├── Launch/                   # Launch screen module
    ├── Home/                     # Home screen module (VIPER)
    ├── Search/                   # Search screen module (VIPER)
    └── SearchDetail/             # Search detail module (VIPER)
```

## Dependencies

- **NetworkKit**: Custom networking layer for API requests
- **OnboardingKit**: Custom onboarding flow (if applicable)

## API Integration

WordHive integrates with two external APIs:

1. **Dictionary API** (`https://api.dictionaryapi.dev`)
   - Fetches word definitions, meanings, phonetics, and examples

2. **Datamuse API** (`https://api.datamuse.com`)
   - Retrieves trending words, synonyms, antonyms, and homophones

## Testing

The project includes comprehensive test coverage:

### Unit Tests (XCTest)
Located in `WordHiveTests/`:
- **HomePresenterTests**: Tests presenter logic and view interactions
- **HomeInteractorTests**: Tests data fetching with mocked network responses
- **SearchInteractorTests**: Tests search functionality
- **SearchPresenterTests**: Tests search presenter logic
- **SearchDetailInteractorTests**: Tests detail data fetching
- **RecentSearchesServiceTests**: Tests local storage functionality

### UI Tests (XCUITest)
Located in `WordHiveUITests/`:
- **LaunchToHomeUITests**: Tests app launch and initial navigation
- **HomeToSearchUITests**: Tests navigation from home to search
- **SearchToSearchDetailUITests**: Tests search flow and detail navigation
- **SearchFunctionalityUITests**: Tests search field interactions

### Mock Implementations
All dependencies are mocked for testing:
- `MockNetworkService`: Simulates network responses
- `MockAudioService`: Mocks audio playback
- `MockRecentSearchesService`: Mocks local storage
- `MockHomeRouter` / `MockSearchRouter`: Mocks navigation
- `MockHomeViewController` / `MockSearchViewController`: Mocks view interactions

## Key Components

### BaseViewController
A shared base class that manages common loading and error state views, reducing code duplication across ViewControllers.

### Services

#### RequestService
Defines all network requests using an enum-based approach:
- Word definitions
- Trending words
- Homophones
- Synonyms
- Antonyms

#### AudioService
Handles audio playback using AVFoundation for word pronunciations.

#### RecentSearchesService
Manages recent search history using UserDefaults with:
- Maximum 5 recent searches
- Automatic duplicate removal
- Case-insensitive search tracking

### Shared Views

- **LoadingSharedView**: Animated loading indicator with blur effect
- **EmptySharedView**: Customizable empty state view for errors
- **CardSharedView**: Reusable card component for word displays
- **AudioSharedButton**: Button component for audio playback

## Setup Instructions

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd WordHive
   ```

2. **Open the project**
   - Open `WordHive.xcodeproj` in Xcode

3. **Install dependencies**
   - Dependencies are managed via Swift Package Manager
   - Xcode will automatically resolve packages on first build

4. **Build and Run**
   - Select your target device or simulator
   - Press `Cmd + R` to build and run

## Requirements

- iOS 18.0+
- Xcode 26.0+
- Swift 6.2+

## Design Patterns

- **VIPER Architecture**: Clean architecture for maintainability
- **Dependency Injection**: Protocol-based dependency injection
- **Compositional Layout**: Modern UICollectionView layouts
- **Protocol-Oriented Programming**: Extensive use of protocols for testability

## Code Quality

- **Separation of Concerns**: Clear boundaries between layers
- **Testability**: All components are easily testable with mocks
- **Reusability**: Shared components and base classes
- **Error Handling**: Comprehensive error handling with user-friendly messages
- **Async/Await**: Modern Swift concurrency for network operations

## Future Enhancements

Potential improvements:
- Offline mode with Core Data caching
- Favorites/Bookmarks functionality
- Word of the day notifications
- Dark mode support
- iPad optimization
- Widget support

## Author

**Muharrem Köroğlu**

Created as part of iOS Bootcamp homework assignments.

## License

This project is created for educational purposes.

---

**Note**: This app requires an active internet connection to fetch word data from external APIs.

