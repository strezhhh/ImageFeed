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
        XCTAssertTrue(webView.waitForExistence(timeout: 7))
        
        let loginTextField = webView.descendants(matching: .textField).element
        XCTAssertTrue(loginTextField.waitForExistence(timeout: 5))
        
        loginTextField.tap()
        loginTextField.typeText("000000@gmail.com")
        app.toolbars.buttons["Done"].tap()
        
        let passwordTextField = webView.descendants(matching: .secureTextField).element
        XCTAssertTrue(passwordTextField.waitForExistence(timeout: 5))
        
        passwordTextField.tap()
        passwordTextField.typeText("000000")
        webView.swipeUp()
        
        webView.buttons["Login"].tap()
        
        let tablesQuery = app.tables
        let cell = tablesQuery.children(matching: .cell).element(boundBy: 0)
        
        XCTAssertTrue(cell.waitForExistence(timeout: 5))
    }
    
    // тестируем сценарий ленты
    func testFeed() throws {
        sleep(2)
        let tablesQuery = app.tables
        sleep(2)
        let cell = tablesQuery.children(matching: .cell).element(boundBy: 0)
        cell.swipeUp()
        sleep(2)
        let cellToLike = tablesQuery.children(matching: .cell).element(boundBy: 0)
        sleep(2)
        let likeYes = cellToLike.buttons["Active"]
        let likeNo = cellToLike.buttons["noActive"]
        if likeYes.exists {
            likeYes.tap()
            XCTAssertTrue(likeNo.waitForExistence(timeout: 3))
        } else {
            likeNo.tap()
        }
        sleep(3)
        if likeNo.exists {
            likeNo.tap()
            XCTAssertTrue(likeYes.waitForExistence(timeout: 3))
        } else {
            likeYes.tap()
        }
        sleep(2)
        cellToLike.tap()
        sleep(2)
        let image = app.scrollViews.images.element(boundBy: 0)
        image.pinch(withScale: 3, velocity: 1)
        sleep(2)
        image.pinch(withScale: 0.5, velocity: -1)
        let backButton = app.buttons["navBackButton"]
        XCTAssertTrue(backButton.waitForExistence(timeout: 5))
        backButton.tap()
    }
    
    // тестируем сценарий профиля
    func testProfile() throws {
        sleep(4)
        app.tabBars.buttons.element(boundBy: 1).tap()
        sleep(2)
        XCTAssertTrue(app.staticTexts["Pol"].exists)
        XCTAssertTrue(app.staticTexts["I'am fine"].exists)
        app.buttons["logoutButton"].tap()
        sleep(2)
        app.alerts["Пока, пока!"].scrollViews.otherElements.buttons["Да"].tap()
    }
    
}
