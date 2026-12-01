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
    
    func largeImageURL(at index: Int) -> String? {
        return nil
    }
    
    func photosCount() -> Int {
        return 25
    }
    
    func photosByIndex(index: Int) -> Photo? {
        return nil

    }
    
    func didTapLike(at: Int) {}
    
    func heightForCell (at: Int, imageViewWidth: CGFloat, verticalInsets: CGFloat) -> CGFloat {
        return 0
    }
    
    func willDisplayCell(at: Int) {}
    
    func viewDidLoad() {
        didLoadViewDidLoad = true
    }
    
}
