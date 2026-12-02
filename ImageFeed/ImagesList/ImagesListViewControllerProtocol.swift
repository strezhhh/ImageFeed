//
//  File.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 01.12.2026.
//

import Foundation

protocol ImagesListViewControllerProtocol: AnyObject {
    
    var presenter: ImagesListPresenterProtocol? { get set }
    
    func updateTableViewAnimated(indexes: [Int])
    
    func updateLike(at index: Int, isLike: Bool)
    
    func showAlert()
    
    func hideProgressHud()
    
}
