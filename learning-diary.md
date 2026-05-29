# Learning Diary Progress

This file tracks course progress and implementation milestones during the Cross-Platform Mobile Application Development course.

## L1 – Course Basics \& Cross-Platform Fundamentals

* Created GitHub repository
* Reviewed course requirements
* Started learning diary
* Studied cross-platform fundamentals
* Compared native and cross-platform development
* Reviewed Flutter overview

## L2 – Flutter Setup \& Development Environment

* Installed Flutter SDK
* Configured Android SDK
* Created Android emulator
* Ran flutter doctor
* Created first Flutter project
* Launched application on emulator
* Tested Hot Reload
* Explored debugging tools

## L3 – Flutter Codelab

* Started Google Flutter Codelab
* Created codelab\_app project
* Ran application on Android emulator
* Tested Hot Reload
* Updated app title to verify correct project
* Committed progress to GitHub
* Added first working Flutter codelab UI
* Implemented random word generator
* Tested Hot Restart and emulator updates

## L3 – Flutter Codelab Continued

* Added BigCard widget for improved UI
* Implemented Like button and favorites functionality
* Added Favorites page
* Implemented NavigationRail navigation
* Added responsive layout using LayoutBuilder
* Tested shared state management with Provider
* Completed Flutter Codelab first app tutorial

## L3 – Dart Language Basics

* Started Dart tutorial exercises
* Practiced basic Dart syntax
* Learned variables, functions and classes
* Explored object-oriented programming features

## L3 – Dart Tutorial Progress

* Verified Dart SDK installation
* Created first Dart CLI project
* Explored Dart command line tools
* Started hands-on Dart tutorial exercises

## L3 – Dart Tutorial Progress

* Created first Dart CLI project
* Modified first Dart program
* Added command handling using arguments
* Implemented version and help commands
* Practiced conditional logic and interactivity

## L3 – Dart Async Programming

* Practiced Future, async and await
* Implemented delayed asynchronous task
* Explored asynchronous execution flow

## L3 – Dart API Exercises

* Added HTTP package dependency
* Practiced async HTTP requests
* Integrated Wikipedia REST API
* Fetched article data from external source
* Explored JSON responses





## L4 – Widgets, Layouts and State



Implemented shared application state using MyAppState



Stored user information centrally in application state



Used ChangeNotifier and notifyListeners() for UI updates



Connected user input to shared application state



Displayed shared user data across multiple views



Practiced state management using Provider



Learned how state can be shared between different widgets



Improved understanding of Flutter widget hierarchy





## L5 – Async Programming \& HTTP



Implemented HTTP POST requests in Flutter



Added networking functionality using the http package



Sent user-generated data to an external REST API



Used async and await for asynchronous operations



Implemented error handling with try/catch



Practiced working with external APIs



Learned how to keep the UI responsive during network operations



Explored asynchronous data flow in Flutter applications





## L6 – App Architecture



* Studied Flutter architecture concepts and MVVM approach
* Attempted to use Flutter compass\_app sample project
* Encountered Windows file path limitations during repository cloning
* Analyzed application structure and responsibilities
* Designed layered application architecture
* Separated UI into reusable widget components
* Centralized shared state using MyAppState
* Used Provider + ChangeNotifier for state management
* Separated HTTP functionality from UI logic
* Designed architecture for future extensibility





## L7 – Testing

What I implemented



I implemented unit tests and widget tests for my Flutter application.



The unit tests verified:



Updating the shared user name

Generating a new word pair



The widget test verified:



UserProfileCard updates the shared application state correctly

User interface updates after user input

What I learned



I learned how to create and run Flutter tests using the flutter test command.



Testing helps verify application behavior and reduces the risk of introducing bugs when modifying existing code.





## L8 – Platform-Specific Features \& Native Code Integration



What I implemented



I experimented with Rust integration using the flutter\_rust\_bridge package.



Rust was installed successfully and the Flutter-Rust bridge setup process was started.



During the experiment, the build process failed because the required MSVC linker tools were missing from the Windows environment.



What I learned



I learned that native code integration requires additional platform-specific build tools.



Flutter applications can communicate with native code through FFI (Foreign Function Interface), allowing access to platform-specific functionality and high-performance libraries.



Native code can be useful when:



Accessing platform-specific APIs

Using existing native libraries

Performing performance-critical calculations

Integrating hardware-specific features





## L9 – Deployment and Release Build Testing



What I implemented



I researched the deployment process for both Google Play Store and Apple App Store.



I also attempted to run the Flutter application in release mode using:



flutter run --release



The release build started successfully, but the build process failed because of a Windows file-locking issue in the Gradle build directory.



What I learned



I learned that release builds differ significantly from debug builds.



## Debug Mode



Includes debugging tools

Supports Hot Reload

Designed for development

Release Mode

Optimized for performance

Does not include debugging features

Intended for production use



I also learned that application deployment requires:



Code signing

Store-specific requirements

Developer accounts

Application review processes

