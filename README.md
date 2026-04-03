# Read Together

It’s a book club app. Invite your friends to read a specific book and discuss it with all the privacy you need. 

> **Note:** This project is currently on hold. It served as a playground for applying software architecture and iOS engineering concepts without the time constraints of production work. The codebase reflects deliberate decisions around modularity, testability, and separation of concerns.

## Project 
### Why CloudKit?

The purpose of this repository is to create a place to test software development ideas. You usually have time constraints to make decisions on your projects. That’s not the case here. 
Privacy is a first-class design constraint, not an afterthought. The plan is to build the entire backend on **CloudKit**, which provides end-to-end encryption and keeps user data in their own iCloud containers — no custom server, no user database under my control. The interesting engineering challenge here is enabling social features (shared reads, group discussions) while respecting CloudKit's privacy model, where you can't query other users' private data by design. Every feature has to be designed around that constraint.

<p align="center">
  <img src="support-files/ui/preview.png" width="300" alt="Read Together — Home Screen"/>
</p>

---

## Highlights

- **Hexagonal Architecture (Ports & Adapters)** — every module exposes protocols (ports) and provides concrete implementations (adapters), making dependencies fully invertible
- **Modular Swift Packages** — five independent SPM packages with clear boundaries and minimal coupling
- **Dependency Injection via Environment** — `Core` receives all dependencies through an `Environment` struct, enabling full mock injection for tests
- **Protocol-Oriented Testing** — comprehensive mocks for every layer (persistence, networking, security) with no third-party test frameworks
- **SwiftUI + UIKit Lifecycle** — modern declarative UI with `AppDelegate`/`SceneDelegate` for full app lifecycle control
- **CoreData Persistence** — repository pattern over CoreData with protocol abstractions
- **Keychain Security** — encrypted token storage behind a clean `EncryptedStore` protocol

---

## Architecture

The app follows **Clean Architecture** principles organized as a hexagonal system. Each layer is a standalone Swift Package with explicit, one-directional dependencies.

<p align="center">
  <img src="support-files/architecture.jpg" width="700" alt="Architecture Diagram"/>
</p>

### Package Dependency Graph

```
App (SwiftUI / UIKit)
 └── Core (Orchestration & Use Cases)
      ├── Domain (Entities — zero dependencies)
      ├── Persistence (CoreData + Repository Adapters)
      │    └── Domain
      ├── ServerClient (API Adapters)
      │    └── Domain
      └── Security (Keychain Adapter)
           └── Domain
```

| Package | Responsibility | Key Pattern |
|---------|---------------|-------------|
| **Domain** | Pure value types — `Book`, `Read`, `AuthenticatedUser` | No dependencies, shareable across targets |
| **Persistence** | CoreData stack, `UserRepository`, `ReadRepository` | Port (protocol) / Adapter (implementation) |
| **ServerClient** | REST API clients for books and reads | Port / Adapter, `AuthToken` abstraction |
| **Security** | Keychain-backed encrypted storage | Port (`EncryptedStore`) / Adapter (`KeychainStore`) |
| **Core** | Singleton orchestrator, use case factories, environment DI | Facade + Factory + Environment injection |

### Port / Adapter in Practice

```
Persistence/
├── Port/
│   ├── UserRepositoryProtocol.swift    ← what the system needs
│   └── ReadRepositoryProtocol.swift
└── Adapter/
    ├── UserRepository.swift            ← how it's fulfilled (CoreData)
    └── ReadRepository.swift
```

Every adapter can be swapped — for mocks in tests, or for an entirely different backing store — without touching the use case layer.

---

## Data Model

<p align="center">
  <img src="support-files/database.jpg" width="500" alt="Database Schema"/>
</p>

Four core entities: **User**, **Book**, **Read** (the act of a group reading a book together), and **Comment** (discussion within a read).

---

## Wireframes & UI Design

Early wireframes that guided the SwiftUI implementation:

<p align="center">
  <img src="support-files/home.jpg" width="250" alt="Home Screen Wireframe"/>
  &nbsp;&nbsp;
  <img src="support-files/create-read.jpg" width="250" alt="Create Read Wireframe"/>
  &nbsp;&nbsp;
  <img src="support-files/comments.jpg" width="250" alt="Comments Wireframe"/>
</p>

---

## Testing Strategy

Tests are structured around **dependency injection at the environment level** — the `Core` singleton receives a fully mocked environment, so each use case is tested in isolation with zero side effects.

```swift
// Mock environment wired in one place
let environment = Environment(
    encryptedStore: MockEncryptedStore(),
    userRepository: MockUserRepository(),
    readRepository: MockReadRepository(),
    bookServerClient: MockBookServerClient(),
    readServerClient: MockReadServerClient()
)
Core.shared.configure(with: environment)
```

Each package has its own test target and Xcode scheme, keeping test runs fast and focused.

<p align="center">
  <img src="support-files/no-frameworks/schemes.png" width="350" alt="Xcode Schemes — one per package"/>
  &nbsp;&nbsp;
  <img src="support-files/no-frameworks/slather.png" width="400" alt="Code Coverage Report"/>
</p>

---

## Project Structure

<p align="center">
  <img src="support-files/no-frameworks/folders.png" width="250" alt="Project Folder Structure"/>
</p>

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| UI | SwiftUI, UIKit (lifecycle) |
| State | Environment-based DI, Use Case pattern |
| Persistence | CoreData, Repository pattern |
| Networking | URLSession (protocol-abstracted) |
| Backend | CloudKit (planned — privacy-by-design, no custom server) |
| Security | Keychain Services |
| Modularization | Swift Package Manager |
| Testing | XCTest, protocol-based mocks (no third-party deps) |
| Coverage | Slather |

---

## Status

This project is **on hold**. The architecture, modularization, and testing infrastructure are in place. Remaining work would include:

- [ ] CloudKit integration — shared zones for group reads, private zones for personal data
- [ ] Solving shared social features within CloudKit's privacy constraints
- [ ] Authentication flow via Sign in with Apple
- [ ] Book search API integration
- [ ] Read creation and sharing
- [ ] Comment threads UI
- [ ] Combine / async-await migration

---

## License

This project is not currently licensed for external use.
