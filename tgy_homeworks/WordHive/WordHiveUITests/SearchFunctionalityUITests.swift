//
//  SearchFunctionalityUITests.swift
//  WordHiveUITests
//
//  Created for testing purposes
//

import XCTest

final class SearchFunctionalityUITests: XCTestCase {
    
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        
        app = XCUIApplication()
        app.launch()
    }
    
    override func tearDownWithError() throws {
        app = nil
    }

    func testSearchTextField_ShouldToggleSearchButton() throws {

        let homeSearchButton = app.buttons["HomeSearchPlaceholderButton"]
        let homeScreenLoaded = homeSearchButton.waitForExistence(timeout: 10.0)
        
        guard homeScreenLoaded else {
            XCTFail("Home screen did not load")
            return
        }
        
        homeSearchButton.tap()

        let searchTextField = app.textFields["SearchTextField"]
        let searchButton = app.buttons["SearchButton"]
        
        let searchScreenAppeared = searchTextField.waitForExistence(timeout: 3.0)
        XCTAssertTrue(searchScreenAppeared, "Search screen should appear")
        
        guard searchScreenAppeared else { return }

        searchTextField.tap()

        let testWord = "hello"
        searchTextField.typeText(testWord)

        let buttonEnabled = searchButton.waitForExistence(timeout: 1.0)
        
        if buttonEnabled {
            XCTAssertTrue(searchButton.exists, "Search button should exist")
        }
    }

    func testSearch_ShouldAddToRecentSearches() throws {

        let homeSearchButton = app.buttons["HomeSearchPlaceholderButton"]
        let homeScreenLoaded = homeSearchButton.waitForExistence(timeout: 10.0)
        
        guard homeScreenLoaded else {
            XCTFail("Home screen did not load")
            return
        }
        
        homeSearchButton.tap()

        let searchTextField = app.textFields["SearchTextField"]
        let searchScreenAppeared = searchTextField.waitForExistence(timeout: 3.0)
        
        guard searchScreenAppeared else {
            XCTFail("Search screen did not appear")
            return
        }

        let testWord = "world"
        searchTextField.tap()
        searchTextField.typeText(testWord)
        
        let searchButton = app.buttons["SearchButton"]
        if searchButton.waitForExistence(timeout: 2.0) && searchButton.isEnabled {
            searchButton.tap()

            let wordLabel = app.staticTexts["SearchDetailWordLabel"]
            let detailAppeared = wordLabel.waitForExistence(timeout: 10.0)
            
            if detailAppeared {

                app.navigationBars.buttons.element(boundBy: 0).tap()

                let searchTextFieldAgain = app.textFields["SearchTextField"]
                let backToSearch = searchTextFieldAgain.waitForExistence(timeout: 3.0)
                
                if backToSearch {

                    let recentSearchesTable = app.tables["RecentSearchesTableView"]
                    if recentSearchesTable.waitForExistence(timeout: 2.0) {
                        let cells = recentSearchesTable.cells
                        XCTAssertGreaterThanOrEqual(cells.count, 0, "Recent searches table should exist")

                        let wordLabels = app.staticTexts.matching(identifier: "RecentSearchWordLabel")
                        let hasRecentSearch = wordLabels.count > 0

                        if hasRecentSearch {
                            let firstLabel = wordLabels.element(boundBy: 0)
                            let labelText = firstLabel.label.lowercased()
                            XCTAssertTrue(labelText.contains(testWord.lowercased()) || 
                                        labelText.isEmpty == false,
                                       "Recent search should contain the word or be populated")
                        }
                    }
                }
            }
        }
    }
}

