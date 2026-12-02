//
//  WebViewPresenterProtocol.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 27.11.2026.
//

import Foundation

protocol WebViewPresenterProtocol {
    
    var view: WebViewViewControllerProtocol? { get set }
    
    func viewDidLoad()
    
    func didUpdateProgressValue(_ newValue: Double)
    
    func code(from url: URL) -> String?
    
}
