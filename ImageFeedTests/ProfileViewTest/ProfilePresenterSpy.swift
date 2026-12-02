//
//  ProfilePresenterSpy.swift
//  ImageFeedTests
//
//  Created by Pavel Strezh on 30.11.2026.
//

@testable import ImageFeed
import XCTest

final class ProfilePresenterSpy: ProfilePresenterProtocol {
    
    
    var view: ProfileViewControllerProtocol?
    
    var didTapLogoutButtonCalled = false
    var didSetupUICalled = false
    
    func didTapLogoutButton() {
        didTapLogoutButtonCalled = true
    }
    
    func didConfirmLogout() {
    }
    
    func didCancelLogout() {
    }
    
    func didSetupUI() {
        didSetupUICalled = true
    }
    
    func didUpdatedURLAvatar() {
    }
    
}
