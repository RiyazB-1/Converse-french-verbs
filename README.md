# Converse — French Verb Conjugation App

A native iOS app (Swift/UIKit) that looks up French verb conjugations across all moods and tenses, built as a team project for a fifth-semester iOS Development course.

## What It Does

- User signs in (token-based authentication against a REST API)
- Browses a list of French verbs in a table view
- Selects a verb to view its full conjugation breakdown (present tense conjugations shown across all six grammatical persons, with infrastructure for additional moods)

## Architecture

Built using the **MVC pattern**, standard for UIKit apps:

```
Controller/   → SignUpViewController, MainViewController, ConjugationsViewController, ViewController
View/         → Custom UITableViewCell (customCell.swift + .xib)
Converse/
  Model/       → Codable structs representing French verb conjugations (Infinitif, Participe, Conditionnel, Imperatif, Indicatif, Subjonctif)
  Service/API/ → Generic networking layer + French verb API client
  Shared/      → Shared app context (stores logged-in user token)
```

## Team & Attribution

This was a 2-person team project. For transparency:

- **Controllers, app lifecycle (AppDelegate/SceneDelegate), shared context, and the custom table view cell** were built by [Riyaz Badhan](https://github.com/RiyazB-1)
- **The networking/API layer** (`API.swift`, `FrenchVerbAPI.swift`) was built collaboratively by Riyaz and a teammate
- **The Model layer** (the `FrenchVerb*Model.swift` Codable structs) was provided as starter code by the course instructor to the entire class, and is included here only because the app depends on it to compile and run — it is not original work by either team member

## Key Concepts Demonstrated

- UIKit `UITableViewDataSource`/`UITableViewDelegate` patterns with custom cells
- MVC architecture in a real iOS app
- REST API integration with token-based authentication
- Core Data model setup (`Converse.xcdatamodeld`)
- Multi-screen navigation between view controllers

## Tech Stack

- Swift, UIKit
- Core Data
- REST API integration (URLSession)

## How to Run

1. Open `Converse.xcodeproj` in Xcode
2. Build and run on a simulator or device
3. The app connects to a backend French verb conjugation API for live data

## Author

Built by [Riyaz Badhan](https://github.com/RiyazB-1) and a teammate, as a fifth-semester iOS Development team project. Model layer provided by the course instructor.
