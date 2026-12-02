//
//  ScreenViewController.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 01.10.2026.
//

import UIKit
import WebKit
import ProgressHUD
import Logging

final class AuthViewController: UIViewController {
    
    // MARK: - Properties
    
    weak var delegate: AuthViewControllerDelegate?
    
    // MARK: - Private Properties
    
    // переменная хранит название ShowWebView
    private let showWebViewSegueIdentifier = "ShowWebView"
    private let alertPresenter = AlertPresenter.shared
    
    // MARK: - Override Methods
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == showWebViewSegueIdentifier {
            guard let webViewViewController = segue.destination as? WebViewViewControllerProtocol
                    else {
                Applogger.error("Ошибка перехода по seque: showWebViewSegueIdentifier")
                assertionFailure("AuthViewController.prepare: Ошибка перехода по seque: showWebViewSegueIdentifier")
                return
            }
            let authHelper = AuthHelper()
            let webViewPresenter = WebViewPresenter(authHelper: authHelper)
            webViewViewController.presenter = webViewPresenter
            webViewPresenter.view = webViewViewController
            webViewViewController.didSetDelegate(self)
        } else {
            super.prepare(for: segue, sender: sender)
        }
    }
    
    deinit {
        print("\(self) уничтожен")
    }
    
}

// MARK: - Extension AuthViewController: WebViewViewControllerDelegate

extension AuthViewController: WebViewViewControllerDelegate {
    
    // метод сообщит, что WebViewViewController получил код, необходимый для получения bearer token
    func webViewViewController(_ vc: WebViewViewController, didAuthenticateWithCode code: String) {
        navigationController?.popViewController(animated: true)
        UIBlockingProgressHUD.show()
        // Метод подготовит POST запрос на bearer token и в случае успеха токен будет записан в storage
        // а управление будет передано SplashViewController
        OAuth2Service.shared.fetchOAuthToken(code: code) { [weak self] result in
            UIBlockingProgressHUD.dismiss()
            switch result {
            case .success(let token):
                OAuth2TokenStorage.shared.store(bearerToken: token)
                Applogger.info("bearerToken успешно создан и сохранен")
                guard let self else {
                    return
                }
                self.delegate?.didAuthenticate(self)
            case .failure(let error):
                Applogger.error("ошибка получения bearerToken", error)
                guard let self else { return }
                alertPresenter.showAlertWithMessage(viewController: self, title: "Что-то пошло не так", message: "Не удалось войти в систему", buttonText: "Ok") {
                    self.navigationController?.popViewController(animated: true)
                }
            }
        }
    }
    
    // Метод сообщит, что юзер отменил авторизацию, нажав кнопку назад
    func webViewViewControllerDidCancel(_ vc: WebViewViewController) {
        navigationController?.popViewController(animated: true)
    }
    
}

