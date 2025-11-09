//
//  HomeToSearchUITests.swift
//  WordHiveUITests
//
//  Created for testing purposes
//

import XCTest

final class HomeToSearchUITests: XCTestCase {
    
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false

        app = XCUIApplication()
        app.launch()
    }
    
    override func tearDownWithError() throws {
        app = nil
    }

    func testHomeToSearch_NavigationFlow() throws {

        let homeSearchButton = app.buttons["HomeSearchPlaceholderButton"]
        let homeScreenLoaded = homeSearchButton.waitForExistence(timeout: 10.0)
        
        XCTAssertTrue(homeScreenLoaded, "Home screen should load")

        if homeScreenLoaded {
            homeSearchButton.tap()

            let searchTextField = app.textFields["SearchTextField"]
            let searchScreenAppeared = searchTextField.waitForExistence(timeout: 3.0)
            
            XCTAssertTrue(searchScreenAppeared, "Search screen should appear after tapping search button")
            
            if searchScreenAppeared {

                XCTAssertTrue(searchTextField.exists, "Search text field should be visible")
                XCTAssertTrue(searchTextField.isHittable, "Search text field should be tappable")

                let placeholder = searchTextField.placeholderValue ?? ""
                XCTAssertTrue(placeholder.contains("Search") || placeholder.contains("word"), 
                            "Search field should have appropriate placeholder")

                let searchButton = app.buttons["SearchButton"]
                XCTAssertTrue(searchButton.exists, "Search button should exist")
            }
        }
    }

    func testSearchScreen_ShouldDisplayRecentSearches() throws {

        let homeSearchButton = app.buttons["HomeSearchPlaceholderButton"]
        let homeScreenLoaded = homeSearchButton.waitForExistence(timeout: 10.0)
        
        guard homeScreenLoaded else {
            XCTFail("Home screen did not load")
            return
        }
        
        homeSearchButton.tap()
        
        let searchTextField = app.textFields["SearchTextField"]
        let searchScreenAppeared = searchTextField.waitForExistence(timeout: 3.0)
        
        XCTAssertTrue(searchScreenAppeared, "Search screen should appear")
        
        if searchScreenAppeared {

            let recentSearchesTable = app.tables["RecentSearchesTableView"]
            XCTAssertTrue(recentSearchesTable.waitForExistence(timeout: 2.0),
                         "Recent searches table should exist")
            XCTAssertTrue(recentSearchesTable.exists, "Recent searches table should be visible")
        }
    }
}

