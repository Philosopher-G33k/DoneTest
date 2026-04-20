# Profile Form Navigation — Design Spec

**Date:** 2026-04-20
**Project:** DoneTest (iOS)

---

## Overview

Replace the default SwiftData template with two screens:
1. **HomeView** — a welcome screen with a button to navigate forward
2. **FormView** — a scrollable form with mixed text and numeric fields

No data persistence. Pure UI exercise.

---

## Constraints

- iOS 15+ deployment target
- SwiftUI only
- Remove all existing SwiftData code (Item model, modelContainer)

---

## Architecture

- `DoneTestApp` remains the entry point but drops `modelContainer` and SwiftData imports
- `ContentView` is replaced by `HomeView`
- `NavigationView` (iOS 15 compatible) wraps `HomeView`
- `NavigationLink` in `HomeView` pushes `FormView` onto the stack
- Back button provided automatically by `NavigationView`

### File structure

```
DoneTest/
  DoneTestApp.swift     — entry point, no SwiftData
  HomeView.swift        — new home screen
  FormView.swift        — new form screen
  ContentView.swift     — deleted (replaced by HomeView)
  Item.swift            — deleted (no longer needed)
```

---

## HomeView

- Full-screen centered `VStack` with spacing
- Title: "Welcome"
- Subtitle: "Fill in your profile details on the next screen"
- `NavigationLink` with label "Fill Profile →", styled with `.buttonStyle(.borderedProminent)`
- Navigation bar hidden via `.navigationBarHidden(true)`

---

## FormView

### Fields (in order)

| # | Label | Type | Keyboard |
|---|-------|------|----------|
| 1 | Full Name | Text | `.default` |
| 2 | Age | Numeric | `.numberPad` |
| 3 | Email Address | Text | `.default` |
| 4 | Height (cm) | Numeric | `.numberPad` |
| 5 | City | Text | `.default` |
| 6 | Weight (kg) | Numeric | `.numberPad` |
| 7 | Phone Number | Numeric | `.numberPad` |

### State

- One `@State private var fieldName: String = ""` per field (7 total)
- `@FocusState private var focusedField: FormField?` where `FormField` is an enum with one case per field

### Layout

- `ScrollView` > `VStack(spacing: 16)` containing one `TextField` per field
- Each `TextField` styled with a rounded border (`.textFieldStyle(.roundedBorder)`)
- Navigation bar title: "Profile Form"

### Keyboard toolbar (numeric fields only)

- `.toolbar` modifier on the `ScrollView` with `ToolbarItem(placement: .keyboard)`
- Toolbar contains a `Spacer` and a "Done" `Button`
- Tapping Done sets `focusedField = nil`, dismissing the keyboard

---

## What is NOT in scope

- Form validation
- Data submission or persistence
- Decimal/float input (integer strings only)
- Custom styling beyond standard SwiftUI components
