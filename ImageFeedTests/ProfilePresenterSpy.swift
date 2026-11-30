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
    var didConfirmLogoutCalled = false
    var didCancelLogoutCalled = false
    var didSetupUICalled = false
    var didUpdatedURLAvatarCalled = false
    
    
    func didTapLogoutButton() {
        didTapLogoutButtonCalled = true
    }
    
    func didConfirmLogout() {
        didConfirmLogoutCalled = true
    }
    
    func didCancelLogout() {
        didCancelLogoutCalled = true
    }
    
    func didSetupUI() {
        didSetupUICalled = true
    }
    
    func didUpdatedURLAvatar() {
        didUpdatedURLAvatarCalled = true
    }
    
}
