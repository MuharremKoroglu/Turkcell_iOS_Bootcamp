//
//  MockHomeRouter.swift
//  WordHiveTests
//
//  Created for testing purposes
//

import Foundation
import UIKit
@testable import WordHive

final class MockHomeRouter: HomeRouterProtocol {

    var navigateCallCount = 0
    var lastNavigationDestination: Routes?

    static func createHomeModule() -> UIViewController {
        return UIViewController()
    }
    
    func navigate(to destination: Routes) {
        navigateCallCount += 1
        lastNavigationDestination = destination
    }
}

