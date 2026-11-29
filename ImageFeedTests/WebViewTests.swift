//
//  ImageFeedTests.swift
//  ImageFeedTests
//
//  Created by Pavel Strezh on 29.11.2026.
//

@testable import ImageFeed
import XCTest

final class WebViewTests: XCTestCase {
    
    func testViewControllerCallsViewDidLoad() {
        // Given
        let webViewViewControllerIdentifier = "WebViewViewController"
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let viewController = storyboard.instantiateViewController(withIdentifier: webViewViewControllerIdentifier) as! WebViewViewController
        let presenter = WebViewPresenterSpy()
        viewController.presenter = presenter
        presenter.view = viewController
        
        // When
        
        _ = viewController.view
        let viewDidLoadCalled = presenter.viewDidLoadCalled
        
        // What
        XCTAssertTrue(viewDidLoadCalled)
    }
    
    // проверит, вызывает ли настоящий презентер после вызова presenter.viewDidLoad() метод loadRequest вьюконтроллера-дублера.
    func testPresenterCallsLoadRequest() {
        
        // Given
        
        // Создаем WebViewViewController-дублер
        let viewController = WebViewViewControllerSpy()
        
        // Создаем authHelper-настоящий
        let authHelper = AuthHelper()
        
        // Создаем WebViewPresenter-настоящий
        let presenter = WebViewPresenter(authHelper: authHelper)
        
        // Подписываем их друг на дружку
        viewController.presenter = presenter
        presenter.view = viewController
        
        

        // When
        
        // После вызова viewDidLoad() презентер должен вызвать 
        presenter.viewDidLoad()
                
        
        // What
        XCTAssertTrue(viewController.loadDidLoaded)

        
    }
    
}
