//
//  ProfilePresenter.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 30.11.2026.
//

import UIKit
import Logging

final class ProfilePresenter {
    
    // MARK: - Properties
    weak var view: ProfileViewControllerProtocol?
    
    // MARK: - Private Properties
    
    private let logoutService = ProfileLogoutService.shared
    private let imageService = ProfileImageService.shared
    private let profileService = ProfileService.shared

}


extension ProfilePresenter: ProfilePresenterProtocol {
    
    func didTapLogoutButton() {
        guard let view else {
            return
        }
        view.NeedCallAlert()
    }
    
    // ГОТОВ!!!
    func didConfirmLogout() {
        logoutService.logout()
        //tabBarController?.selectedIndex = 0
    }
    
    // ГОТОВ!!!
    func didCancelLogout() {
        
    }
    
    // запрашиваем актуальные поля для профиля
    // Подготавливаем модель
    //  передаем вьюхе
    func didSetupUI() {
        guard let profile = ProfileService.shared.profile else {
            Applogger.error("переменная ProfileService.shared.profile пустая")
            return
        }
        guard let view else {
            return
        }
        view.setupProfileDetails(profile: profile)
        didUpdatedURLAvatar()
    }
    
    // ГОТОВ!!!
    func didUpdatedURLAvatar() {
        guard
            let urlString = imageService.avatarURL,
            let url = URL(string: urlString)
        else {
            Applogger.error("ошибка создания URL из строки: imageService.avatarURL")
            return
        }
        guard let view else {
            return
        }
        view.updateAvatar(url: url)
    }
    
}
