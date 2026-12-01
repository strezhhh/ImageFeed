//
//  ImagesListPresenterMock.swift
//  ImageFeedTests
//
//  Created by Pavel Strezh on 01.12.2026.
//

@testable import ImageFeed
import XCTest

final class ImagesListPresenterSpy: ImagesListPresenterProtocol {
    
    var view: ImagesListViewControllerProtocol?
    
    var didLoadViewDidLoad = false
    
    var heightForCellCalled = false
    var receivedRow: Int?
    var receivedImageViewWidth: CGFloat?
    var receivedVerticalInsets: CGFloat?
    var heightForCellReturnValue: CGFloat = 0
    
    func largeImageURL(at index: Int) -> String? {
        return nil
    }
    
    func photosCount() -> Int {
        return 3
    }
    
    func photosByIndex(index: Int) -> Photo? {
        return nil

    }
    
    func didTapLike(at: Int) {}
    
    func heightForCell (at index: Int, imageViewWidth: CGFloat, verticalInsets: CGFloat) -> CGFloat {
        heightForCellCalled = true
        receivedRow = index
        receivedImageViewWidth = imageViewWidth
        receivedVerticalInsets = verticalInsets
        
        return heightForCellReturnValue
    }
    
    func willDisplayCell(at: Int) {}
    
    func viewDidLoad() {
        didLoadViewDidLoad = true
    }
    
}
