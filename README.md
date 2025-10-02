# GitHub Demo Project

A sample iOS app built with SwiftUI that lets you search GitHub users and shows the selected user's profile information and public repositories.

- Xcode 26.0.1
- Swift 5
- Swift Concurrency (async/await)
- SwiftUI + MVVM + Coordinator architecture
- Dependency injection (SearchBuilder/Dependency)

---

## Features

- Search GitHub users
- User detail screen (profile information)
- List the selected user's public repositories
- Show error and loading states to the user

---

## Screen Flow

1. User Search (UserSearchView)
   - Searches GitHub users with the query typed into the search bar.
   - Results are listed; tapping a user navigates to the detail screen.
2. User Detail (UserDetailView)
   - User's profile information (avatar, name, profile link)
   - User's public repositories (name, description, repo link)

Navigation is managed with a Coordinator (UserSearchCoordinator) on top of a SwiftUI NavigationStack.

---

## Architecture

- SwiftUI + MVVM + Coordinator
  - UserSearchCoordinator: Manages NavigationStack path and page creation
  - UserSearchCoordinatorView: Root view hosting the NavigationStack
  - SearchBuilder: Builder protocol that constructs screens (Dependency conforms to this protocol)
- Service Layer
  - GHManagerProtocol / GHManager: Service handling GitHub API requests
  - NetworkClientProtocol / NetworkClient: Client handling HTTP requests
- Models
  - Contains models that used in app
- Dependency Injection
  - A Dependency object is created in GithubDemoApp and provided to the Coordinator as the builder.
  - Views receive services via the builder/DI (e.g., GHManagerProtocol)

---

## Unit Tests
- GHManagerTests, NetworkClientTests and ViewModels are added

---

## GitHub Rate Limit and Personal Access Token

During development, you can enable a token-based flow in NetworkClient to avoid hitting GitHub’s unauthenticated request rate limit.

1) Enable the commented-out token-based request block inside NetworkClient.swift.
2) Comment out the urlSession.data(from:) line in the same method (otherwise the two flows conflict and this class’s unit testability is affected).
3) Add your personal access token to the Authorization header.
