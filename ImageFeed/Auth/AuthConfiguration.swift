//
//  Constants.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 30.09.2026.
//

import Foundation


// MARK: - Enumeration

// Все что связано с авторизацией
struct AuthConfiguration {
    let accessKey: String // их может быть два
    let secretKey: String // их может быть два
    let redirectURI: String // "urn:ietf:wg:oauth:2.0:oob"
    let accessScope: String // "public+read_user+write_likes"
    let authURLString: String // "https://api.unsplash.com"
    let authNativeString: String
    let tokenURLString: String // "https://unsplash.com/oauth/token"
    let grantType: String // "authorization_code"
    let codeString: String
    
    init(
        accessKey: String,
        secretKey: String,
        redirectURI: String,
        accessScope: String,
        authURLString: String,
        authNativeString: String,
        tokenURLString: String,
        grantType: String,
        codeString: String
    ) {
        self.accessKey = accessKey
        self.secretKey = secretKey
        self.redirectURI = redirectURI
        self.accessScope = accessScope
        self.authURLString = authURLString
        self.authNativeString = authNativeString
        self.tokenURLString = tokenURLString
        self.grantType = grantType
        self.codeString = codeString
    }
    
    static var standard: AuthConfiguration {
        return AuthConfiguration (
            accessKey: ConstantsAuthConfiguration.accessKey,
            secretKey: ConstantsAuthConfiguration.secretKey,
            redirectURI: ConstantsAuthConfiguration.redirectURI,
            accessScope: ConstantsAuthConfiguration.accessScope,
            authURLString: ConstantsAuthConfiguration.authURLString,
            authNativeString: ConstantsAuthConfiguration.authNativeURLString,
            tokenURLString: ConstantsAuthConfiguration.authTokenURLString,
            grantType: ConstantsAuthConfiguration.grantType,
            codeString: ConstantsAuthConfiguration.codeString
        )
    }
}

