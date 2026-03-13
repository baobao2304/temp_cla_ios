# [Your Project Name] - iOS Clean Architecture

[![Swift Version][swift-image]][swift-url]
[![Platform][platform-image]][platform-url]
[![License][license-image]][license-url]

## 📖 Introduction

[Your Project Name] is an iOS application built utilizing Uncle Bob's **Clean Architecture** principles, combined with the **MVVM (Model-View-ViewModel)** [or VIPER/MVI] design pattern. The primary goal of this architecture is to achieve a strict separation of concerns, making the codebase highly readable, maintainable, scalable, and highly testable.

## 🏗 Architecture Overview

The project is divided into 3 main layers, strictly adhering to the "Dependency Rule" (outer layers can only depend on inner layers, never the other way around):

1. **Domain Layer (The Core)**
   - Contains the core business logic.
   - Includes: `Entities` (Core Models), `Use Cases` (Interactors), and `Repository Interfaces`.
   - **Characteristics:** Completely isolated and independent of any third-party frameworks (including UIKit or SwiftUI).

2. **Data Layer**
   - Responsible for managing and providing data to the application.
   - Includes: `Repository Implementations` (Implementing Domain interfaces), `Data Sources` (Remote APIs, Local Databases), and `DTOs` (Data Transfer Objects).
   - **Characteristics:** Depends on the Domain layer.

3. **Presentation Layer (UI)**
   - Responsible for rendering data and handling user interactions.
   - Includes: `Views` (SwiftUI/UIKit), `ViewModels`, and `Coordinators/Routers` (Navigation).
   - **Characteristics:** Depends on the Domain layer (via Use Cases).

## 🛠 Tech Stack

* **Language:** Swift 5.x
* **UI Framework:** [SwiftUI / UIKit]
* **UI Architecture:** MVVM + Coordinator
* **Concurrency:** [Async/Await / Combine / RxSwift]
* **Networking:** [URLSession / Alamofire]
* **Local Storage:** [CoreData / Realm / UserDefaults]
* **Dependency Injection:** [Swinject / Factory / Manual]
* **Package Manager:** [Swift Package Manager (SPM) / CocoaPods]

## 📂 Folder Structure

```text
├── [Your Project Name]
│   ├── Application/          # App Delegate, Scene Delegate, DI Container
│   ├── Presentation/         # UI Layer
│   │   ├── Common/           # Reusable UI Components
│   │   ├── Modules/          # Grouped by features (Login, Home...)
│   │   │   └── Home/
│   │   │       ├── View/
│   │   │       ├── ViewModel/
│   │   │       └── Coordinator/
│   ├── Domain/               # Core Business Logic
│   │   ├── Entities/         # Domain Models
│   │   ├── UseCases/         # Business Logic Execution
│   │   └── Interfaces/       # Repository Protocols
│   ├── Data/                 # Data Layer
│   │   ├── Repositories/     # Repository Implementations
│   │   ├── Network/          # API Services, Endpoints
│   │   ├── Local/            # Database (CoreData, Realm)
│   │   └── Mapping/          # Mapping DTOs to Domain Entities
│   ├── Resources/            # Assets, Fonts, Localizable.strings
│   └── Utilities/            # Extensions, Helpers
├── [Your Project Name]Tests/         # Unit Tests (Domain, Data, ViewModels)
└── [Your Project Name]UITests/       # UI Tests