//
//  File.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 01.12.2026.
//

import Foundation

protocol ImagesListPresenterProtocol: AnyObject {
    
    var view: ImagesListViewControllerProtocol? { get set }
    
    func largeImageURL(at index: Int) -> String?
    
    func photosCount() -> Int
    
    func photosByIndex(index: Int) -> Photo?
    
    func didTapLike(at: Int)
    
    func heightForCell (at: Int, imageViewWidth: CGFloat, verticalInsets: CGFloat) -> CGFloat
    
    func willDisplayCell(at: Int)
    
    func viewDidLoad()
    
}
