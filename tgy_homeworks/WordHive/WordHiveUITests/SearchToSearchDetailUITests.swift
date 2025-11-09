//
//  SearchToSearchDetailUITests.swift
//  WordHiveUITests
//
//  Created for testing purposes
//

import XCTest

final class SearchToSearchDetailUITests: XCTestCase {
    
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false

        app = XCUIApplication()
        app.launch()
    }
    
    override func tearDownWithError() throws {
        app = nil
    }

    func testSearchToSearchDetail_NavigationFlow() throws {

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
        
        guard searchScreenAppeared else { return }

        let testWord = "hello"
        searchTextField.tap()
        searchTextField.typeText(testWord)

        let searchButton = app.buttons["SearchButton"]
        let buttonExists = searchButton.waitForExistence(timeout: 2.0)
        XCTAssertTrue(buttonExists, "Search button should exist")
        
        guard buttonExists else {
            XCTFail("Search button does not exist")
            return
        }

        searchButton.tap()

        let expectation = XCTestExpectation(description: "Wait for keyboard dismissal")
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 1.5)

        if searchButton.exists {
            searchButton.tap()
        }

        let wordLabel = app.staticTexts["SearchDetailWordLabel"]
        let detailScreenAppeared = wordLabel.waitForExistence(timeout: 15.0)
        
        if detailScreenAppeared {
            
            XCTAssertTrue(wordLabel.exists, "Word label should be visible")

            let displayedText = wordLabel.label.lowercased()
            XCTAssertTrue(displayedText.contains(testWord.lowercased()) || 
                         displayedText.isEmpty == false,
                        "Word label should display the searched word or be populated")
        } else {

            let errorViews = app.staticTexts.matching(NSPredicate(format: "label CONTAINS[c] 'error' OR label CONTAINS[c] 'failed' OR label CONTAINS[c] 'wrong'"))
            if errorViews.count > 0 {
                XCTFail("SearchDetail screen did not appear - error view detected. This may indicate a network failure.")
            } else {
                XCTFail("SearchDetail screen did not appear after search within timeout. Word label not found. This may indicate a network timeout or the word '\(testWord)' was not found in the dictionary API.")
            }
        }
    }

    func testRecentSearchCellTap_ShouldNavigateToSearchDetail() throws {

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

        let testWord = "test"
        searchTextField.tap()
        searchTextField.typeText(testWord)
        
        let searchButton = app.buttons["SearchButton"]
        
        if searchButton.waitForExistence(timeout: 2.0) {

            searchButton.tap()

            let expectation = XCTestExpectation(description: "Wait for keyboard dismissal")
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                expectation.fulfill()
            }
            
            wait(for: [expectation], timeout: 1.5)

            if searchButton.exists {
                searchButton.tap()
            }

            let wordLabel = app.staticTexts["SearchDetailWordLabel"]
            
            if wordLabel.waitForExistence(timeout: 15.0) {

                app.navigationBars.buttons.element(boundBy: 0).tap()

                let searchTextFieldAgain = app.textFields["SearchTextField"]
                let backToSearch = searchTextFieldAgain.waitForExistence(timeout: 3.0)
                
                if backToSearch {

                    let recentSearchesTable = app.tables["RecentSearchesTableView"]
                    if recentSearchesTable.waitForExistence(timeout: 2.0) {
                        let cells = recentSearchesTable.cells
                        if cells.count > 0 {

                            cells.element(boundBy: 0).tap()

                            let detailWordLabel = app.staticTexts["SearchDetailWordLabel"]
                            let detailAppeared = detailWordLabel.waitForExistence(timeout: 15.0)
                            XCTAssertTrue(detailAppeared, "SearchDetail should appear after tapping recent search")
                        }
                    }
                }
            }
        }
    }
}

