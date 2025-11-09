//
//  MockSearchRouter.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import Foundation
import UIKit
@testable import WordHive

final class MockSearchRouter: SearchRouterProtocol {

    var navigateToSearchDetailCallCount = 0
    var lastNavigatedWord: String?

    static func createSearchModule() -> UIViewController {
        return UIViewController()
    }
    
    func navigateToSearchDetail(with word: String) {
        navigateToSearchDetailCallCount += 1
        lastNavigatedWord = word
    }
}

