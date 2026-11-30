//
//  ProfileViewController.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 16.09.2026.
//

import UIKit
import Kingfisher
import Logging

final class ProfileViewController: UIViewController {
    
    // MARK: - Properties

    var presenter: ProfilePresenterProtocol?
    
    // MARK: - Private Properties
    
    private let avatarImageIdentifier = "UserPhoto"
    private let avatarDefaultImageIdentifier = "person.crop.circle.fill"
    private let exitIconIdentifier = "iconExit"
    private let backgroungColor = "YP Black"
    private let placeholderName = "tab_profile_active"
    
    var avatarImageView: UIImageView?
    var nameLabel: UILabel?
    var exitButton: UIButton?
    var usernameLabel: UILabel?
    var bioLabel: UILabel?
    
    // обсервер "нового" API на блоках
    private var profileImageServiceObserver: NSObjectProtocol?
    
    //private var profileLogoutService = ProfileLogoutService.shared
    private let alertPresenter = AlertPresenter.shared
        
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupObserver()
        initPresenter()
        setupUI()
    }
    
    deinit {
        print("\(self) уничтожен")
    }
    
    // MARK: - Private Methods
    
    private func setupUI() {
        setupAvatar()
        setupNameLabel()
        setupUsernameLabel()
        setupBioLabel()
        setupBackgroundColor()
        setupExitButton()
        self.presenter?.didSetupUI()
    }
        
    // создает презентер и добавляет зависимость
    private func initPresenter() {
        if presenter == nil {
            presenter = ProfilePresenter()
            presenter?.view = self
        }
    }
    
    // Презентер решает когда вызвать и что сделать по нажатию
    private func showAlert() {
        alertPresenter.showAlertWithMessage(
            viewController: self,
            title: "Пока, пока!",
            message: "Уверены, что хотите выйти?",
            buttonText: "Да",
            completion: { [weak self] in
                guard let self else { return }
                self.presenter?.didConfirmLogout()
            },
            secondButtonText: "Нет",
            secondCompletion: { [weak self] in
                guard let self else { return }
                self.presenter?.didCancelLogout()
            })
    }
    
    // Метод присвоит нужный цвет экрану профиля
    private func setupBackgroundColor() {
        view.backgroundColor = UIColor(named: backgroungColor)
    }
    
    // Подписывается на обновления
    private func setupObserver() {
        profileImageServiceObserver = NotificationCenter.default
            .addObserver(
                forName: ProfileImageService.didChangeNotification,
                object: nil,
                queue: .main
            ) { [weak self] _ in
                guard let self else { return }
                self.presenter?.didUpdatedURLAvatar()
            }
    }
    
    // Метод создает аватарку
    private func setupAvatar() {
        avatarImageView = UIImageView(image: UIImage(systemName: avatarDefaultImageIdentifier))
        guard let avatarImageView else {
            return }
        avatarImageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(avatarImageView)
        avatarImageView.tintColor = .white
        avatarImageView.widthAnchor.constraint(equalToConstant: 70).isActive = true
        avatarImageView.heightAnchor.constraint(equalToConstant: 70).isActive = true
        avatarImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32).isActive = true
        avatarImageView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16).isActive = true
        avatarImageView.layer.cornerRadius = 35
//        let placeholderImage = UIImage(systemName: placeholderName)
//        avatarImageView.image = placeholderImage
    }
    
    // Метод установит Имя пользователя
    private func setupNameLabel() {
        nameLabel = UILabel()
        guard let nameLabel else { return }
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(nameLabel)
        let style = Fonts.nameFontSF23Regular
        nameLabel.attributedText = NSAttributedString(
            string: "Имя",
            attributes: [
                .font: style.font,
                .foregroundColor: style.color,
                .kern: style.kern
            ]
        )
        guard let avatarImageView else { return }
        NSLayoutConstraint.activate([
            nameLabel.leadingAnchor.constraint(equalTo: avatarImageView.leadingAnchor),
            nameLabel.topAnchor.constraint(equalTo: avatarImageView.bottomAnchor, constant: 8)
        ])
    }
    
    // Метод установит кнопку выхода из профиля пользователя
    private func setupExitButton() {
        let exitIconImage = UIImage(named: exitIconIdentifier)
        guard let exitIconImage else { return }
        exitButton = UIButton.systemButton(
            with: exitIconImage,
            target: self,
            action: #selector(self.didTapButton)
        )
        guard let exitButton else { return }
        exitButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(exitButton)
        exitButton.tintColor = .ypRed
        exitButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20).isActive = true
        guard let avatarImageView else { return }
        exitButton.centerYAnchor.constraint(equalTo: avatarImageView.centerYAnchor).isActive = true
    }
    
    // Метод установит лейбл юзернейм
    private func setupUsernameLabel() {
        usernameLabel = UILabel()
        guard let usernameLabel else { return }
        usernameLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(usernameLabel)
        let style = Fonts.usernameFontSF13RegularYPWhite50
        usernameLabel.attributedText = NSAttributedString(
            string: "Юзернейм",
            attributes: [
                .font: style.font,
                .foregroundColor: style.color,
                .kern: style.kern
            ]
        )
        guard let nameLabel else { return }
        NSLayoutConstraint.activate([
            usernameLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            usernameLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 8)
        ])
    }
    
    // Метод установит лейбл статуса
    private func setupBioLabel() {
        bioLabel = UILabel()
        guard let bioLabel else { return }
        bioLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bioLabel)
        let style = Fonts.bioFontSF13RegularYPWhite
        bioLabel.attributedText = NSAttributedString(
            string: "Био",
            attributes: [
                .font: style.font,
                .foregroundColor: style.color,
                .kern: style.kern
            ]
        )
        guard let usernameLabel else { return }
        NSLayoutConstraint.activate([
            bioLabel.leadingAnchor.constraint(equalTo: usernameLabel.leadingAnchor),
            bioLabel.topAnchor.constraint(equalTo: usernameLabel.bottomAnchor, constant: 8)
        ])
    }
    
    // Метод выхода из профиля пользователя
    @objc
    private func didTapButton() { //[weak self] _ in
        //guard let self else { return }
        self.presenter?.didTapLogoutButton()
    }
    
}



extension ProfileViewController: ProfileViewControllerProtocol {
    
    // вызовет алерту
    func NeedCallAlert() {
        showAlert()
    }
    
    // Метод загрузит актуальную аватарку профиля в avatarImageView
    func updateAvatar(url: URL) {
        guard let avatarImageView else {
            Applogger.error("ошибка обновления аватарки")
            return
        }
        let processor = RoundCornerImageProcessor(cornerRadius: avatarImageView.layer.cornerRadius)
        avatarImageView.kf.indicatorType = .activity
        avatarImageView.kf.setImage(with: url,
                                    placeholder: UIImage(systemName: avatarDefaultImageIdentifier),
                                    options: [
                                        .processor(processor)
                                    ])
    }
    
    // Утсановит актуальные данные в лейблы профиля
    func setupProfileDetails(profile: Profile) {
        print(profile)
        nameLabel?.text = profile.name
        usernameLabel?.text = profile.loginName
        bioLabel?.text = profile.bio ?? ""
    }
    
}
