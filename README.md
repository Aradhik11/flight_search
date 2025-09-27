### Installation
```bash
# Clone the repository
git clone https://github.com/Aradhik11/flight_search.git
cd flight_search

# Install dependencies
flutter pub get

# Generate mocks for testing
flutter packages pub run build_runner build

# Run the app
flutter run
```

### Running Tests
```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage
```

## 10. Features Implemented

### ✅ Core Requirements
- **UI Components**: Search form with dropdowns, date picker, flight results list, flight details screen
- **Networking**: Integration with Aviationstack API
- **State Management**: Riverpod for state management
- **Clean Architecture**: Proper separation of concerns with data, domain, and presentation layers
- **Testing**: Unit tests for use cases and widget tests

### ✅ Bonus Features
- **Filtering**: Status-based filtering and price display
- **Favorites**: Local storage using SharedPreferences
- **Loading States**: Comprehensive loading, error, and empty state handling
- **Modern UI**: Material 3 design with smooth animations and responsive layout

### 🎨 UI/UX Features
- **Figma Design Implementation**: Following the provided design guidelines
- **Responsive Layout**: Adaptive to different screen sizes
- **Loading Animations**: Smooth transitions and loading indicators
- **Error Handling**: User-friendly error messages
- **Empty States**: Meaningful empty state illustrations

### 🔧 Technical Features
- **Dependency Injection**: GetIt for clean dependency management
- **Error Handling**: Comprehensive error handling with Either pattern
- **Local Storage**: Favorite flights persistence
- **Mock Data**: Realistic mock pricing when API doesn't provide it
- **Null Safety**: Full null safety implementation