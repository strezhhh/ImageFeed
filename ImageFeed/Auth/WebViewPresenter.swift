//
//  WebViewPresenter.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 27.11.2026.
//

import Foundation
import Logging
import WebKit


final class WebViewPresenter {

    weak var view: WebViewViewControllerProtocol?
    
    private let authConfiguration: AuthConfiguration

    init(authConfiguration: AuthConfiguration) {
        self.authConfiguration = authConfiguration
    }

}

// MARK: - Extensions WebViewPresenter: WebViewPresenterProtocol

extension WebViewPresenter: WebViewPresenterProtocol {
    
    func viewDidLoad() {
        guard var urlComponents = URLComponents(string: authConfiguration.authURLString) else {
            Applogger.error("ошибка создания URLComponents из строки: \(authConfiguration.authURLString)")
            return
        }
        urlComponents.queryItems = [
            URLQueryItem(name: RequestParameterKey.clientID, value: authConfiguration.accessKey),
            URLQueryItem(name: RequestParameterKey.redirectURI, value: authConfiguration.redirectURI),
            URLQueryItem(name: RequestParameterKey.responseType, value: authConfiguration.codeString),
            URLQueryItem(name: RequestParameterKey.scope, value: authConfiguration.accessScope)
        ]
        guard let url = urlComponents.url else {
            Applogger.error("ошибка создания url из urlComponents")
            return
        }
        let request = URLRequest(url: url)
        guard let view else {
            Applogger.error("ошибка создания view")
            return
        }
        didUpdateProgressValue(0)
        view.load(request: request)
    }
    
    func didUpdateProgressValue(_ newValue: Double) {
        let newProgressValue = Float(newValue)
        print(newValue)
        guard let view else { return }
        view.setProgressValue(newProgressValue)
        
        let shouldHiddenProgress = shouldHideProgress(for: newProgressValue)
        view.setProgressHidden(shouldHiddenProgress)
    }
    
    private func shouldHideProgress(for value: Float) -> Bool {
        abs(value - 1.0) <= 0.0001
    }
    
    // Метод возвращает код авторизации, если он получен
    func code(from url: URL) -> String? {
        if
            let urlComponents = URLComponents(string: url.absoluteString),
            urlComponents.path == authConfiguration.authNativeString,
            let items = urlComponents.queryItems,
            let codeItem = items.first(where: {$0.name == authConfiguration.codeString} )
        {
            return codeItem.value
        } else {
            return nil
        }
    }
    
}
