//
//  WebViewViewControllerProtocol.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 01.10.2026.
//

import Foundation
import WebKit

protocol WebViewViewControllerProtocol: AnyObject {

    var presenter: WebViewPresenterProtocol? { get set }
    
    func didSetDelegate(_ delegate: WebViewViewControllerDelegate?)
    
    func load(request: URLRequest)
    
    func setProgressValue(_ newValue: Float)
    
    func setProgressHidden(_ isHidden: Bool)
    
}
