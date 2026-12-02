//
//  ProfileService.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 22.10.2026.
//

import Foundation
import Logging

final class ProfileService {
    
    // MARK: - Shared Properties
    
    static let shared = ProfileService()
    
    // MARK: - Private Properties
    
    private var session = URLSession.shared
    private var task: URLSessionTask?
    private(set) var profile: Profile?
    private var apiConfiguration: APIConfiguration
    
    // MARK: - Initialization
    
    private init () {
        let conf = URLSessionConfiguration.default
        conf.timeoutIntervalForRequest = 10
        self.session = URLSession(configuration: conf)
        self.apiConfiguration = APIConfiguration.standard
    }
    
    // MARK: - Methods
    
    // метод обнулит данные профиля
    func cleanProfile() {
        profile = nil
    }
    
    // Метод создаст GET-запрос личной информации профиля пользователя по адресу "https://api.unsplash.com/me"
    func fetchProfile(_ token: String, completion: @escaping (Result<Profile, Error>) -> Void) {
        self.task?.cancel()
        guard let request = makeRequestProfile(bearer: token)
                else {
            Applogger.error("ошибка создания экземпляра реквеста из метода makeRequestProfile(bearer...)")
            completion(.failure(NetworkError.invalidRequest))
            return
        }
        task = session.objectTask(for: request) { [weak self] (result: Result<ProfileResult, Error>) in
            DispatchQueue.main.async {
                switch result {
                case .success(let result):
                    let profile = Profile (
                        username: result.username,
                        name: [result.firstName, result.lastName]
                            .compactMap { $0 }
                            .joined(separator: " ")
                        ,
                        loginName: "@\(result.username)",
                        bio: result.bio
                    )
                    ProfileService.shared.profile = profile
                    completion(.success(profile))
                case .failure(let error):
                    Applogger.error("ошибка получения данных профиля", error)
                    completion(.failure(error))
                }
                self?.task = nil
            }
        }
        task?.resume()
    }
    
    // MARK: - Private Methods
    
    private func makeRequestProfile(bearer token: String) -> URLRequest? {
        guard
            let url = URL(string: apiConfiguration.defaultBaseURLString + apiConfiguration.profileDetailsPath)
                else {
            Applogger.error("ошибка создания url из строки:  \(apiConfiguration.defaultBaseURLString + apiConfiguration.profileDetailsPath)")
            assertionFailure("ProfileService.makeRequestProfile: ошибка создания url из строки:  \(apiConfiguration.defaultBaseURLString + apiConfiguration.profileDetailsPath)")
            return nil
        }
        var request = URLRequest(url: url)
        request.httpMethod = HTTPMethod.get
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        return request
    }
    
}

