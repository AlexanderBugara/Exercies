# Exercies

Exercies is a demo iOS application showcasing a modular **Composable Architecture** approach to building scalable, testable, and maintainable features.

The app is structured in layers (**UI**, **Presentation**, **Domain**, **Infrastructure**) and can be easily extended or adapted for different backends, caching strategies, or UI compositions.

---

## 🏗 Architecture

- **Composable architecture** – each feature is self-contained and composed into the app at the `FeedUIComposer` level.
- **FeedUIComposer** is the central place for wiring dependencies:
  - Configure the app to run against **network stubs** (useful for testing or previews).
  - Configure the app to run against the **real network**, by providing a base URL and adjusting endpoints.

---

## 🌐 Networking

- The networking layer is abstracted via an `HTTPClient` protocol.
- For testing or demo purposes, you can inject **URL stubs** into `FeedUIComposer`.
- To use a real backend:
  1. Substitute your **base URL**.
  2. Modify the **endpoints** inside `Endpoint` files.

---

## 💾 Caching

- A caching mechanism **can be organized** using:
  - Core Data
  - File storage
  - Or any other persistence layer

⚠️ Since caching was not required in the original task, **it has not been implemented** in this version.

---

## 📂 Project Structure

- `FeedUIComposer`: Main composition point for dependencies (network, presentation, UI).
- `FeedPresentationAdapter`: Bridges network loading with presentation.
- `LoadResourcePresenter`: Handles loading, error, and success state presentation.
- `FeedView`: SwiftUI-based feed view consuming the composed dependencies.

---

## 🚀 Getting Started

1. Clone the repository.
2. Open `MyApp.xcodeproj` in Xcode.
3. Inside `FeedUIComposer`, configure whether to use:
   - **Stubbed networking** (default for local development).
   - **Real networking** with your own base URL and endpoints.
4. Run the app on the simulator or device.

---

## 🧪 Testing

Thanks to the composable design, `FeedUIComposer` can inject **network stubs** for unit tests or UI previews.
This makes it simple to simulate both success and error cases without relying on real network calls.

---

