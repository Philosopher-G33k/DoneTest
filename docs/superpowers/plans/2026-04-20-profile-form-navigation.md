# Profile Form Navigation Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the default SwiftData template with a two-screen app — a Home screen with a navigation button and a Form screen with 7 mixed text/numeric fields and a keyboard Done toolbar.

**Architecture:** `NavigationView` (iOS 15 compatible) wraps `HomeView`. A `NavigationLink` pushes `FormView`. `FormView` uses `@FocusState` with a `FormField` enum to track focus and a `.keyboard` toolbar item to dismiss the number pad.

**Tech Stack:** SwiftUI, XCTest (UI tests), Swift Testing (unit tests), iOS 15+ deployment target.

---

## File Map

| Action | Path | Responsibility |
|--------|------|----------------|
| Modify | `DoneTest/DoneTestApp.swift` | Entry point — remove SwiftData, use `HomeView` |
| Delete | `DoneTest/ContentView.swift` | Replaced by `HomeView.swift` |
| Delete | `DoneTest/Item.swift` | SwiftData model no longer needed |
| Create | `DoneTest/HomeView.swift` | Welcome screen with navigation button |
| Create | `DoneTest/FormView.swift` | Form screen with 7 fields + keyboard toolbar |
| Modify | `DoneTestTests/DoneTestTests.swift` | Unit test for `FormField` enum |
| Modify | `DoneTestUITests/DoneTestUITests.swift` | UI tests for navigation and form |

---

## Task 1: Set deployment target to iOS 15

**Files:**
- Modify: `DoneTest.xcodeproj/project.pbxproj`

- [ ] **Step 1: Update deployment target in project.pbxproj**

Open Xcode → select the `DoneTest` project in the navigator → select the `DoneTest` target → General tab → set "Minimum Deployments" to **iOS 15.0**.

Alternatively, edit `DoneTest.xcodeproj/project.pbxproj` directly and replace the two occurrences of `IPHONEOS_DEPLOYMENT_TARGET = 26.1;` (in the Debug and Release build configurations for the DoneTest app target — not the test targets) with:

```
IPHONEOS_DEPLOYMENT_TARGET = 15.0;
```

- [ ] **Step 2: Verify the change**

```bash
grep "IPHONEOS_DEPLOYMENT_TARGET" DoneTest.xcodeproj/project.pbxproj
```

Expected output should show `15.0` for the main app target entries (two lines — Debug and Release), and the existing value for test targets.

- [ ] **Step 3: Commit**

```bash
git add DoneTest.xcodeproj/project.pbxproj
git commit -m "chore: set deployment target to iOS 15"
```

---

## Task 2: Remove SwiftData boilerplate

**Files:**
- Delete: `DoneTest/ContentView.swift`
- Delete: `DoneTest/Item.swift`
- Modify: `DoneTest/DoneTestApp.swift`

- [ ] **Step 1: Delete ContentView.swift and Item.swift**

```bash
rm DoneTest/ContentView.swift
rm DoneTest/Item.swift
```

Also remove them from the Xcode project navigator (right-click → Delete → Move to Trash) so the build doesn't error on missing references.

- [ ] **Step 2: Rewrite DoneTestApp.swift**

Replace the entire file content with a temporary placeholder so the build stays green while we add the new views:

```swift
import SwiftUI

@main
struct DoneTestApp: App {
    var body: some Scene {
        WindowGroup {
            Text("Loading...")
        }
    }
}
```

- [ ] **Step 3: Verify the project builds successfully**

In Xcode press ⌘B. Expected: build succeeds. The placeholder `Text("Loading...")` keeps the module compilable while HomeView and FormView are added in later tasks.

- [ ] **Step 4: Commit**

```bash
git add DoneTest/DoneTestApp.swift
git rm DoneTest/ContentView.swift DoneTest/Item.swift
git commit -m "chore: remove SwiftData boilerplate, scaffold NavigationView entry point"
```

---

## Task 3: Write failing unit test for FormField enum

**Files:**
- Modify: `DoneTestTests/DoneTestTests.swift`

- [ ] **Step 1: Write the test**

Replace the file content with:

```swift
import Testing
@testable import DoneTest

struct DoneTestTests {

    @Test func formFieldEnumHasSevenCases() {
        let allCases: [FormField] = [
            .fullName, .age, .emailAddress, .height, .city, .weight, .phoneNumber
        ]
        #expect(allCases.count == 7)
    }

}
```

- [ ] **Step 2: Run the test to verify it fails**

In Xcode press ⌘U or run:

```bash
xcodebuild test -scheme DoneTest -destination 'platform=iOS Simulator,name=iPhone 16' -only-testing:DoneTestTests 2>&1 | tail -20
```

Expected: build error — `Cannot find type 'FormField' in scope`. This confirms the test is wired correctly.

---

## Task 4: Create FormField enum and FormView

**Files:**
- Create: `DoneTest/FormView.swift`

- [ ] **Step 1: Create FormView.swift**

```swift
import SwiftUI

enum FormField {
    case fullName, age, emailAddress, height, city, weight, phoneNumber
}

struct FormView: View {
    @State private var fullName: String = ""
    @State private var age: String = ""
    @State private var emailAddress: String = ""
    @State private var height: String = ""
    @State private var city: String = ""
    @State private var weight: String = ""
    @State private var phoneNumber: String = ""

    @FocusState private var focusedField: FormField?

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                TextField("Full Name", text: $fullName)
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .fullName)

                TextField("Age", text: $age)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                    .focused($focusedField, equals: .age)

                TextField("Email Address", text: $emailAddress)
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .emailAddress)

                TextField("Height (cm)", text: $height)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                    .focused($focusedField, equals: .height)

                TextField("City", text: $city)
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .city)

                TextField("Weight (kg)", text: $weight)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                    .focused($focusedField, equals: .weight)

                TextField("Phone Number", text: $phoneNumber)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                    .focused($focusedField, equals: .phoneNumber)
            }
            .padding()
        }
        .navigationTitle("Profile Form")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .keyboard) {
                HStack {
                    Spacer()
                    Button("Done") {
                        focusedField = nil
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationView {
        FormView()
    }
}
```

- [ ] **Step 2: Run the unit test to verify it now passes**

In Xcode press ⌘U or:

```bash
xcodebuild test -scheme DoneTest -destination 'platform=iOS Simulator,name=iPhone 16' -only-testing:DoneTestTests 2>&1 | tail -20
```

Expected: `formFieldEnumHasSevenCases` — PASS.

- [ ] **Step 3: Commit**

```bash
git add DoneTest/FormView.swift DoneTestTests/DoneTestTests.swift
git commit -m "feat: add FormField enum and FormView with 7 mixed fields and keyboard Done toolbar"
```

---

## Task 5: Write failing UI test for navigation

**Files:**
- Modify: `DoneTestUITests/DoneTestUITests.swift`

- [ ] **Step 1: Write UI tests**

Replace the file content with:

```swift
import XCTest

final class DoneTestUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testHomeScreenShowsButton() throws {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.staticTexts["Welcome"].exists)
        XCTAssertTrue(app.buttons["Fill Profile →"].exists)
    }

    @MainActor
    func testNavigationToFormScreen() throws {
        let app = XCUIApplication()
        app.launch()

        app.buttons["Fill Profile →"].tap()

        XCTAssertTrue(app.navigationBars["Profile Form"].exists)
        XCTAssertTrue(app.textFields["Full Name"].exists)
        XCTAssertTrue(app.textFields["Age"].exists)
        XCTAssertTrue(app.textFields["Phone Number"].exists)
    }

}
```

- [ ] **Step 2: Run UI tests to verify they fail**

In Xcode press ⌘U or:

```bash
xcodebuild test -scheme DoneTest -destination 'platform=iOS Simulator,name=iPhone 16' -only-testing:DoneTestUITests/DoneTestUITests/testHomeScreenShowsButton 2>&1 | tail -20
```

Expected: FAIL — "Welcome" static text not found (HomeView doesn't exist yet).

---

## Task 6: Create HomeView

**Files:**
- Create: `DoneTest/HomeView.swift`

- [ ] **Step 1: Create HomeView.swift**

```swift
import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Welcome")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Fill in your profile details on the next screen")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            NavigationLink(destination: FormView()) {
                Text("Fill Profile →")
            }
            .buttonStyle(.borderedProminent)
            .padding(.top, 12)
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    NavigationView {
        HomeView()
    }
}
```

- [ ] **Step 2: Build the project**

In Xcode press ⌘B.

Expected: build succeeds with no errors.

- [ ] **Step 3: Wire HomeView into DoneTestApp.swift**

Replace `DoneTest/DoneTestApp.swift` content with:

```swift
import SwiftUI

@main
struct DoneTestApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView {
                HomeView()
            }
            .navigationViewStyle(.stack)
        }
    }
}
```

- [ ] **Step 4: Build the project**

In Xcode press ⌘B.

Expected: build succeeds with no errors.

- [ ] **Step 5: Run all tests**

In Xcode press ⌘U or:

```bash
xcodebuild test -scheme DoneTest -destination 'platform=iOS Simulator,name=iPhone 16' 2>&1 | grep -E "Test (passed|failed|Suite)"
```

Expected: All tests pass — unit test `formFieldEnumHasSevenCases` and UI tests `testHomeScreenShowsButton`, `testNavigationToFormScreen`.

- [ ] **Step 6: Commit**

```bash
git add DoneTest/HomeView.swift DoneTest/DoneTestApp.swift DoneTestUITests/DoneTestUITests.swift
git commit -m "feat: add HomeView, wire NavigationView in app entry point, add UI tests"
```

---

## Task 7: Manual smoke test

- [ ] **Step 1: Run the app in the simulator**

In Xcode select an iPhone 15 or iPhone 16 simulator and press ⌘R.

- [ ] **Step 2: Verify Home screen**

- "Welcome" title is visible
- Subtitle text is visible
- "Fill Profile →" button is visible and styled blue/filled

- [ ] **Step 3: Navigate to Form screen**

Tap "Fill Profile →". Verify:
- Screen title changes to "Profile Form"
- Back button ("< Back") is visible in navigation bar
- All 7 fields are visible in order: Full Name, Age, Email Address, Height (cm), City, Weight (kg), Phone Number

- [ ] **Step 4: Verify text keyboard fields**

Tap "Full Name" — default text keyboard appears. No toolbar "Done" button should appear above it (toolbar is only for number pad fields).

- [ ] **Step 5: Verify numeric keyboard fields with Done button**

Tap "Age" — number pad appears. A "Done" button appears in the toolbar above the keyboard. Tap "Done" — keyboard dismisses.

Repeat for Height, Weight, Phone Number.

- [ ] **Step 6: Verify back navigation**

Tap the back button — returns to Home screen.

- [ ] **Step 7: Final commit if any tweaks were made**

```bash
git add -A
git commit -m "fix: smoke test adjustments"
```
