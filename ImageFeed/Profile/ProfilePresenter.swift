//
//  ProfilePresenter.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 30.11.2026.
//

import Foundation

final class ProfilePresenter {
    
    // MARK: - Properties
    weak var view: ProfileViewControllerProtocol?
    
    // MARK: - Private Properties
    
    private let logoutService = ProfileLogoutService.shared
    private let imageService = ProfileImageService.shared
    private let profileService = ProfileService.shared
   
    override func viewDidLoad() {
        super.viewDidLoad()
        setupObserver()

    }
    
    func didTapLogoutButton() {
        guard let view else {
            return
        }
        view.
    }

    // Подписываемся на нотификацию
    private func setupObserver () {
        profileImageServiceObserver = NotificationCenter.default
            .addObserver(
                forName: ProfileImageService.didChangeNotification,
                object: nil,
                queue: .main
            ) { [weak self] _ in
                guard let self else { return }
                self.updateAvatar()
            }
    }
    
    
    
    
}


extension ProfilePresenter: ProfilePresenterProtocol {
    
    func didTapLogoutButton()
    
    func didConfirmLogout() {
        logoutService.logout()
        //tabBarController?.selectedIndex = 0
    }
    
    func didCancelLogout() {
        
    }
    
    
}
