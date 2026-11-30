//
//  ProfilePresenterProtocol.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 30.11.2026.
//

import Foundation

protocol ProfilePresenterProtocol: AnyObject {
    
    var view: ProfileViewControllerProtocol? { get set }
    
    func didTapLogoutButton() 
    
    func didConfirmLogout()
    
    func didCancelLogout()
    
    
    
}


protocol ProfileViewControllerProtocol: AnyObject {
    
    var presenter: ProfilePresenterProtocol? { get }
    
    
    
    func NeedCallAlert()
    
}
