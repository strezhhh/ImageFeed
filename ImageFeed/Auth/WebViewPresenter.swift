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

}

// MARK: - Extensions WebViewPresenter: WebViewPresenterProtocol

extension WebViewPresenter: WebViewPresenterProtocol {
    
    func viewDidLoad() {
        guard var urlComponents = URLComponents(string: ConstantsValue.unsplashAuthorizeURLString) else {
            Applogger.error("ошибка создания URLComponents из строки: \(ConstantsValue.unsplashAuthorizeURLString)")
            return
        }
        urlComponents.queryItems = [
            URLQueryItem(name: ConstantsName.clientID, value: ConstantsValue.accessKey),
            URLQueryItem(name: ConstantsName.redirectURI, value: ConstantsValue.redirectURI),
            URLQueryItem(name: ConstantsName.responseType, value: ConstantsName.codeString),
            URLQueryItem(name: ConstantsName.scope, value: ConstantsValue.accessScope)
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
            urlComponents.path == ConstantsValue.oauthAuthorizeNative,
            let items = urlComponents.queryItems,
            let codeItem = items.first(where: {$0.name == ConstantsName.codeString} )
        {
            return codeItem.value
        } else {
            return nil
        }
    }
    
}
