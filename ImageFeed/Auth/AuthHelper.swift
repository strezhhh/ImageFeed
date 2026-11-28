//
//  AuthHelper.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 29.11.2026.
//

import Foundation
import Logging

final class AuthHelper: AuthHelperProtocol {
    
    // MARK: - Private Properties
    
    private let authConfiguration: AuthConfiguration

    // MARK: - Inicialization
    
    init(authConfiguration: AuthConfiguration = .standard) {
        self.authConfiguration = authConfiguration
    }
    
    // MARK: - Methods
    
    func authRequest() -> URLRequest? {
        guard let url = authURL() else {
            Applogger.error("url отсутствует")
            return nil
        }
        return URLRequest(url: url)
    }
    
    func code(from url: URL) -> String? {
        if
            let urlComponents = URLComponents(string: url.absoluteString),
            urlComponents.path == authConfiguration.authNativeString,
            let items = urlComponents.queryItems,
            let codeItem = items.first(where: {$0.name == authConfiguration.codeString} )
        {
            return codeItem.value
        } else {
            Applogger.error("code отсутствует")
            return nil
        }
    }
    
    // MARK: - Private Methods
    
    private func authURL() -> URL? {
        guard var urlComponents = URLComponents(string: authConfiguration.authURLString) else {
            Applogger.error("ошибка создания URLComponents из строки: \(authConfiguration.authURLString)")
            return nil
        }
        urlComponents.queryItems = [
            URLQueryItem(name: RequestParameterKey.clientID, value: authConfiguration.accessKey),
            URLQueryItem(name: RequestParameterKey.redirectURI, value: authConfiguration.redirectURI),
            URLQueryItem(name: RequestParameterKey.responseType, value: authConfiguration.codeString),
            URLQueryItem(name: RequestParameterKey.scope, value: authConfiguration.accessScope)
        ]
        guard let url = urlComponents.url else {
            Applogger.error("ошибка создания url из urlComponents")
            return nil
        }
            return url
        }
    
}
