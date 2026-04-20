//
//  DoneTestUITests.swift
//  DoneTest
//
//  Created by Ishan Malviya on 20/04/26.
//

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
