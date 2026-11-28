//
//  OAuth2Service.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 07.10.2026.
//

import Foundation
import Logging

final class OAuth2Service {
    
    // MARK: - Properties
    
    static let shared = OAuth2Service()
    
    // MARK: - Private Properties
    
    private var session: URLSession
    private var task: URLSessionTask?
    private var lastCode: String?
    private let authConfiguration: AuthConfiguration
    private let apiConfiguration: APIConfiguration
    
    // MARK: - Initialization
    private init(
        authConfiguration: AuthConfiguration = .standard,
        apiConfiguration: APIConfiguration = .standard
    ) {
        let conf = URLSessionConfiguration.default
        conf.timeoutIntervalForRequest = 10
        self.session = URLSession(configuration: conf)
        self.authConfiguration = authConfiguration
        self.apiConfiguration = apiConfiguration
    }
    
    // MARK: - Methods
    
    // Make a POST URLrequest to https://unsplash.com/oauth/token
    func fetchOAuthToken(code: String, completion: @escaping (Result<String, Error>) -> Void) {
        assert(Thread.isMainThread)
        guard lastCode != code else {
            completion(.failure(NetworkError.invalidRequest))
            return
        }
        task?.cancel()
        lastCode = code
        guard let request = makeRequestOAuthToken(code: code) else {
            Applogger.error("ошибка создания экземпляра реквеста")
            completion(.failure(NetworkError.invalidRequest))
            return
        }
        
        task = session.objectTask(for: request) { [weak self] (result: Result<OAuthTokenResponseBody, Error>) in
            switch result {
            case .success(let response):
                completion(.success(response.bearerToken))
            case .failure(let error):
                Applogger.error("ошибка получения bearerToken", error)
                completion(.failure(error))
            }
            self?.task = nil
            self?.lastCode = nil
        }
        task?.resume()
        
    }
    
    // MARK: - Private Methods
    
    // prepare a POST URLrequest to https://unsplash.com/oauth/token
    private func makeRequestOAuthToken(code: String) -> URLRequest? {
        guard
            var urlComponents = URLComponents(string: authConfiguration.tokenURLString)
                else {
            Applogger.error("ошибка создания URLComponents из строки:  \(authConfiguration.tokenURLString)")
            return nil
        }
        urlComponents.queryItems = [
            URLQueryItem(name: RequestParameterKey.clientID, value: authConfiguration.accessKey),
            URLQueryItem(name: RequestParameterKey.clientSecret, value: authConfiguration.secretKey),
            URLQueryItem(name: RequestParameterKey.redirectURI, value: authConfiguration.redirectURI),
            URLQueryItem(name: RequestParameterKey.codeString, value: code),
            URLQueryItem(name: RequestParameterKey.grantType, value: authConfiguration.grantType)
        ]
        guard
            let urlOAuthToken = urlComponents.url
                else {
            Applogger.error("ошибка создания URL из URLComponents")
            return nil
        }
        var request = URLRequest(url: urlOAuthToken)
        request.httpMethod = HTTPMethod.post
        return request
    }
    
}
