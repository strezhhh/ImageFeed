//
//  WebViewViewControllerSpy.swift
//  ImageFeedTests
//
//  Created by Pavel Strezh on 29.11.2026.
//

@testable import ImageFeed
import Foundation

final class WebViewViewControllerSpy: WebViewViewControllerProtocol {
    
    var loadDidLoaded: Bool = false
    
    var presenter: WebViewPresenterProtocol?
    
    
    
    func didSetDelegate(_ delegate: WebViewViewControllerDelegate?) {
        
    }
    
    func load(request: URLRequest) {
        loadDidLoaded = true
    }
    
    func setProgressValue(_ newValue: Float) {
        
    }
    
    func setProgressHidden(_ isHidden: Bool) {
        
    }
    
    
}

