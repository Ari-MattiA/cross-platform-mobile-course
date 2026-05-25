# Learning Diary Progress

This file tracks course progress and implementation milestones during the Cross-Platform Mobile Application Development course.

## L1 – Course Basics & Cross-Platform Fundamentals

- Created GitHub repository
- Reviewed course requirements
- Started learning diary
- Studied cross-platform fundamentals
- Compared native and cross-platform development
- Reviewed Flutter overview

## L2 – Flutter Setup & Development Environment

- Installed Flutter SDK
- Configured Android SDK
- Created Android emulator
- Ran flutter doctor
- Created first Flutter project
- Launched application on emulator
- Tested Hot Reload
- Explored debugging tools

## L3 – Flutter Codelab

- Started Google Flutter Codelab
- Created codelab_app project
- Ran application on Android emulator
- Tested Hot Reload
- Updated app title to verify correct project
- Committed progress to GitHub

- Added first working Flutter codelab UI
- Implemented random word generator
- Tested Hot Restart and emulator updates

## L3 – Flutter Codelab Continued

- Added BigCard widget for improved UI
- Implemented Like button and favorites functionality
- Added Favorites page
- Implemented NavigationRail navigation
- Added responsive layout using LayoutBuilder
- Tested shared state management with Provider
- Completed Flutter Codelab first app tutorial

## L3 – Dart Language Basics

- Started Dart tutorial exercises
- Practiced basic Dart syntax
- Learned variables, functions and classes
- Explored object-oriented programming features

## L3 – Dart Tutorial Progress

- Verified Dart SDK installation
- Created first Dart CLI project
- Explored Dart command line tools
- Started hands-on Dart tutorial exercises

## L3 – Dart Tutorial Progress

- Created first Dart CLI project
- Modified first Dart program
- Added command handling using arguments
- Implemented version and help commands
- Practiced conditional logic and interactivity

## L3 – Dart Async Programming

- Practiced Future, async and await
- Implemented delayed asynchronous task
- Explored asynchronous execution flow

## L3 – Dart API Exercises

- Added HTTP package dependency
- Practiced async HTTP requests
- Integrated Wikipedia REST API
- Fetched article data from external source
- Explored JSON responses

L6 – App Architecture

Tutustuin Flutterin arkkitehtuurimalliin ja MVVM-ajatteluun. Yritin käyttää Flutterin compass_app-esimerkkiprojektia, mutta Windows-ympäristössä sample-repositoryn kloonaaminen epäonnistui pitkien iOS-tiedostopolkujen vuoksi.

Tästä huolimatta analysoin oman sovellukseni rakennetta ja jaoin sen loogisiin kerroksiin:

Flutter App
│
├── UI Layer
│   ├── GeneratorPage
│   ├── FavoritesPage
│   ├── UserProfileCard
│   └── ApiPostCard
│
├── State Layer
│   └── MyAppState
│
├── Networking Layer
│   └── HTTP POST
│
└── Data Layer
    ├── favorites
    └── userName

Mitä opin:
Opin erottamaan käyttöliittymän, sovellustilan ja verkkoliikenteen omiin vastuisiin. Ymmärsin, että selkeä kerrosrakenne helpottaa sovelluksen ylläpitoa ja laajentamista.