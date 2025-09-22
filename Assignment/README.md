# Streaming Metadata Explorer

An iOS SwiftUI application that retrieves metadata from streaming services by reverse-engineering their internal APIs.

## Features

### Core Features
- **Video Search**: Search for videos by ID or title
- **Metadata Display**: View comprehensive video information including:
  - Title, description, series information
  - Release date, duration, genre, rating
  - Poster and thumbnail images
- **Authentication**: Support for both hardcoded credentials and WebView login
- **Error Handling**: Graceful handling of network errors and authentication issues

### Bonus Features
- **WebView Login**: Authenticate through streaming service web interface
- **DRM Information**: Display manifest URLs, license URLs, and FairPlay certificates
- **Search Results**: Browse multiple search results
- **Demo Mode**: Test the app with sample data

## Architecture

The app follows MVVM architecture with the following structure:

```
Assignment/
├── Models/
│   ├── VideoMetadata.swift      # Data model for video metadata
│   └── APIError.swift          # Error handling model
├── Services/
│   ├── MetadataService.swift   # API service for fetching metadata
│   └── AuthManager.swift       # Authentication and credential management
├── Views/
│   ├── ContentView.swift       # Main interface
│   ├── MetadataDetailView.swift # Detailed metadata display
│   └── WebViewLogin.swift      # WebView authentication
├── ViewModels/
│   └── MetadataViewModel.swift # UI state management
└── Utils/
    └── NetworkInterceptor.swift # WebView request interception
```

## Usage

1. **Launch the app** - Demo credentials are automatically loaded
2. **Search for videos** - Enter a video ID or title in the search field
3. **View metadata** - Tap on search results or metadata cards to see details
4. **Authentication** - Use the Login button to authenticate via WebView (demo mode available)

## Technical Implementation

- **SwiftUI**: Modern declarative UI framework
- **Combine**: Reactive programming for data flow
- **WebKit**: WebView integration for authentication
- **URLSession**: Network requests with custom headers and cookies
- **UserDefaults**: Persistent storage for credentials

## Demo Mode

The app includes a demo mode that:
- Automatically loads sample credentials
- Returns mock metadata for testing
- Simulates network delays
- Provides sample search results

## Requirements

- iOS 15.0+
- Xcode 14.0+
- Swift 5.7+

## Future Enhancements

- Support for multiple streaming services
- Offline caching of metadata
- Search history persistence
- Enhanced UI with custom styling
- Real API integration with actual streaming services
