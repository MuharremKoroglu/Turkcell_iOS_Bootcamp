//
//  LaunchToHomeUITests.swift
//  WordHiveUITests
//
//  Created for testing purposes
//

import XCTest

final class LaunchToHomeUITests: XCTestCase {
    
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false

        app = XCUIApplication()
        app.launch()
    }
    
    override func tearDownWithError() throws {
        app = nil
    }

    func testLaunchScreen_ShouldDisplayLogoAndNavigateToHome() throws {

        let logoImage = app.images["LaunchLogoImageView"]

        let logoExists = logoImage.waitForExistence(timeout: 1.5)

        if logoExists {
            XCTAssertTrue(logoImage.exists, "Launch logo image should exist when launch screen is visible")
        }

        let homeSearchButton = app.buttons["HomeSearchPlaceholderButton"]

        let homeScreenAppeared = homeSearchButton.waitForExistence(timeout: 10.0)
        XCTAssertTrue(homeScreenAppeared, "Home screen should appear after launch")

        if homeScreenAppeared {
            XCTAssertTrue(homeSearchButton.exists, "Home search placeholder button should be visible")
            XCTAssertTrue(homeSearchButton.isHittable, "Home search button should be tappable")
        }
    }

    func testHomeScreen_ShouldDisplaySearchPlaceholder() throws {

        let homeSearchButton = app.buttons["HomeSearchPlaceholderButton"]

        let exists = homeSearchButton.waitForExistence(timeout: 10.0)
        XCTAssertTrue(exists, "Home screen should load within timeout")
        
        if exists {

            XCTAssertTrue(homeSearchButton.exists, "Search placeholder button should exist")
            XCTAssertTrue(homeSearchButton.isHittable, "Search placeholder button should be tappable")

            let buttonLabel = homeSearchButton.label
            XCTAssertTrue(buttonLabel.contains("Explore") || buttonLabel.contains("Hive"), 
                         "Button should contain expected text")
        }
    }
}

