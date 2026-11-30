//
//  ProfileViewTest.swift
//  ImageFeedTests
//
//  Created by Pavel Strezh on 30.11.2026.
//

@testable import ImageFeed
import XCTest

final class ProfileViewTest: XCTestCase {

    func testProfileViewControllerUpdateLabelFromProfile () {
        
        // Given
        let profileVC = ProfileViewController()
        profileVC.viewDidLoad()
        let testProfile = Profile(
            username: "Username",
            name: "Name",
            loginName: "@Username",
            bio: "bio")
        
        // When
        profileVC.setupProfileDetails(profile: testProfile)
        
        //What
        XCTAssertEqual(profileVC.nameLabel?.text , testProfile.name)
        XCTAssertEqual(profileVC.usernameLabel?.text , testProfile.loginName)
        XCTAssertEqual(profileVC.bioLabel?.text , testProfile.bio)
    }

    func testProfileVCDidSetupUICalled() {
        
        // given
        let profileVC = ProfileViewController()
        let presenterSpy = ProfilePresenterSpy()
        profileVC.presenter = presenterSpy
        //presenterSpy.view = profileVC
        
        // when
        _ = profileVC.view
        let didCalled = presenterSpy.didSetupUICalled

        // what
        XCTAssertTrue(didCalled)
    }
    
    
    func testProfileVCDidTapLogoutButtonCalled() {
        // given
        let profileVC = ProfileViewController()
        let presenterSpy = ProfilePresenterSpy()
        profileVC.presenter = presenterSpy
        //presenterSpy.view = profileVC
        
        // when
        _ = profileVC.view
        //profileVC.perform(Selector(("didTapButton")))
        profileVC.exitButton?.sendActions(for: .touchUpInside)
        
        let didTapLogout = presenterSpy.didTapLogoutButtonCalled
        
        // what
        XCTAssertTrue(didTapLogout)
    }
    
    
}
