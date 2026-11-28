//
//  AuthHelper.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 29.11.2026.
//

import Foundation

final class AuthHelper: AuthHelperProtocol {
    
    // MARK: -
    
    private let authConfiguration: AuthConfiguration

    // MARK: -
    
    init(authConfiguration: AuthConfiguration = .standard) {
        self.authConfiguration = authConfiguration
    }
    
    // MARK: -
    
    func authRequest() -> URLRequest? {
        
        return nil
    }
    
    func code(from url: URL) -> String? {
        
        return nil
    }
}
