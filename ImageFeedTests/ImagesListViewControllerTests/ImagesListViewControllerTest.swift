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
        let didLoadViewDidLoad = presenter.didLoadViewDidLoad
        
        //What
        XCTAssertTrue(didLoadViewDidLoad)
    }
    
    
    func testImagesListViewControllerHeightForCell() {
        
        // Given
        let presenter = ImagesListPresenterSpy()
        presenter.heightForCellReturnValue = 200
        
        let ImagesListViewControllerIdentifier = "ImagesListViewController"
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let imageListVC = storyboard.instantiateViewController(withIdentifier: ImagesListViewControllerIdentifier) as! ImagesListViewController
        
        imageListVC.presenter = presenter
        imageListVC.loadViewIfNeeded()

        let row = 3
        let tableView = UITableView()
        let indexPath = IndexPath(row: row, section: 0)
        tableView.frame = CGRect(x: 0, y: 0, width: 400, height: 800)
        
        // When
        let height = imageListVC.tableView(
            tableView,
            heightForRowAt: indexPath
        )
        
        //What
        XCTAssertTrue(presenter.heightForCellCalled)
        XCTAssertEqual(presenter.receivedRow, row)
        XCTAssertEqual(presenter.receivedImageViewWidth,  tableView.bounds.width - 32)
        XCTAssertEqual(presenter.receivedVerticalInsets, 8)
        XCTAssertEqual(height, 200)
    }
    
}

