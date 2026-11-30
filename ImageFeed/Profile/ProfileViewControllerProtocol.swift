//
//  ProfileViewControllerProtocol.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 30.11.2026.
//

import UIKit

protocol ProfileViewControllerProtocol: AnyObject {
    
    var presenter: ProfilePresenterProtocol? { get }
    
    func updateAvatar(url: URL)
    
    func NeedCallAlert()
    
    func setupProfileDetails(profile: Profile)

}
