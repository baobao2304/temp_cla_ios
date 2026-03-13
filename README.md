# ⏱ Todo & Stopwatch - iOS Clean Architecture (Full Version)

[![Swift Version][swift-image]][swift-url]
[![Platform][platform-image]][platform-url]
[![UI Framework][ui-image]][ui-url]

## 📖 Project Overview

This is a modern task management and stopwatch application built with **SwiftUI**. The primary goal of this project is to demonstrate a scalable, testable, and maintainable architecture using **Clean Architecture** and **MVVM**. It avoids third-party libraries to showcase the power of native Apple frameworks like **Combine** and **Swift Concurrency**.

## ✨ Key Features

- **Dynamic Task Creation:** Add tasks with specific titles and durations.
- **Real-time Stopwatch:** A precision timer built with `Combine` that tracks time elapsed with Start/Stop/Reset functionality.
- **State-of-the-Art Navigation:** Implements the `NavigationStack` API (iOS 16+) with centralized Router logic to decouple Views from navigation.
- **Pure Dependency Injection:** A manual `AppDIContainer` manages the lifecycle of all services, repositories, and ViewModels.

## 🛠 Tech Stack & Frameworks

### **Frontend (UI/UX)**
- **SwiftUI:** Apple's modern declarative framework for building high-performance user interfaces.
- **Pure App Lifecycle:** Utilizing the modern `@main` app structure (no AppDelegate/SceneDelegate).
- **SF Symbols:** Integrated Apple's system icons for a consistent and native iOS experience.

### **Architecture & Patterns**
- **Clean Architecture:** Strict separation of concerns across **Domain**, **Data**, and **Presentation** layers.
- **MVVM (Model-View-ViewModel):** Efficiently decouples UI from business logic using state-driven updates.
- **Manual Dependency Injection:** A centralized `AppDIContainer` acts as a factory for all modules, facilitating easier testing and maintenance.
- **Data-Driven Navigation:** Leverages `NavigationStack` (iOS 16+) for a robust, decoupled routing system.

### **Reactive & Asynchronous Programming**
- **Combine:** Utilized for reactive data binding and precision timer logic using `Timer.publish`.
- **Swift Concurrency (Async/Await):** Modern asynchronous programming to handle repository operations smoothly without "callback hell".

### **Data Management**
- **In-Memory Storage:** Current implementation for temporary data persistence, designed to be easily swappable with CoreData or SwiftData.
- **Protocol-Oriented Programming:** Uses interfaces to define strict contracts between layers, ensuring the system is highly modular.

## 🏗 Architectural Layers

Following Uncle Bob's Clean Architecture, the project is decoupled into:

1. **Domain Layer:** Entities (`TodoItem`), Use Cases (`AddTodoUseCase`), and Repository Interfaces.
2. **Data Layer:** Implementations of repositories (`DefaultTodoRepository`) and data mapping.
3. **Presentation Layer:** SwiftUI Views and ViewModels powered by `@StateObject` and `@Published`.

## 📂 Project Structure

```text
temp_cla_ios/
├── Application/
│   ├── temp_cla_iosApp.swift     # App Entry Point
│   └── DIContainer/
│       └── AppDIContainer.swift  # Dependency Injection & Factory
├── Presentation/
│   ├── Modules/
│   │   ├── Home/                 # Root Menu & Navigation Route
│   │   ├── AddTodo/              # Task Entry Module
│   │   └── TodoTimer/            # Stopwatch/Timer Module
├── Domain/
│   ├── Entities/                 # Business Models
│   ├── UseCases/                 # Business Logic
│   └── Interfaces/               # Repository Protocols
└── Data/
    └── Repositories/             # Data Source Implementations