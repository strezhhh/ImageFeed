//
//  ImageFeedUITests.swift
//  ImageFeedUITests
//
//  Created by Pavel Strezh on 01.12.2026.
//

import XCTest

final class ImageFeedUITests: XCTestCase {
    
    private let app = XCUIApplication()
    
    // Запуск приложения
    override func setUpWithError() throws {
        continueAfterFailure = false
        app.launch()
    }
    
    // тестируем сценарий авторизации
    func testAuth() throws {
                
        app.buttons["Authenticate"].tap()
        
        let webView = app.webViews["UnsplashWebView"]
        XCTAssertTrue(webView.waitForExistence(timeout: 5))
        
        let loginTextField = webView.descendants(matching: .textField).element
        XCTAssertTrue(loginTextField.waitForExistence(timeout: 5))
        
        loginTextField.tap()
        loginTextField.typeText("@gmail.com")
        app.toolbars.buttons["Done"].tap()
        
        let passwordTextField = webView.descendants(matching: .secureTextField).element
        XCTAssertTrue(passwordTextField.waitForExistence(timeout: 5))
        
        passwordTextField.tap()
        passwordTextField.typeText("")
        webView.swipeUp()
        
        webView.buttons["Login"].tap()
        
        let tablesQuery = app.tables
        let cell = tablesQuery.children(matching: .cell).element(boundBy: 0)
        
        XCTAssertTrue(cell.waitForExistence(timeout: 5))
        
    }
    
    // тестируем сценарий ленты
    func testFeed() throws {
        
    }
    
    // тестируем сценарий профиля
    func testProfile() throws {
    }
    
}
