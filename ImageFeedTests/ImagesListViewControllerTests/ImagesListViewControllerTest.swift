//
//  ImagesListViewControllerTest.swift
//  ImageFeedTests
//
//  Created by Pavel Strezh on 01.12.2026.
//

@testable import ImageFeed
import XCTest

final class ImagesListViewControllerTest: XCTestCase {
    
    func testImagesListViewControllerDidLoadPresenterViewDidiLoadPresenter() {
        // Given
        
        let presenter = ImagesListPresenterSpy()

        let ImagesListViewControllerIdentifier = "ImagesListViewController"
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let imageListVC = storyboard.instantiateViewController(withIdentifier: ImagesListViewControllerIdentifier) as! ImagesListViewController
        imageListVC.presenter = presenter
                
        // When
        imageListVC.loadViewIfNeeded()
        var didLoadViewDidLoad = presenter.didLoadViewDidLoad
        
        //What
        XCTAssertTrue(didLoadViewDidLoad)
    }
    
    
    
    
}

