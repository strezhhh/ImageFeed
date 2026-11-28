//
//  Constants.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 28.11.2026.
//

import Foundation

enum ConstantsAuthConfiguration {
    // первый комплект ключей
    static let accessKey: String = "SDon0102NwDOuEgfm6gzP9O035HcVNWH7kxaU_JSk0w"
    static let secretKey: String = "7dXqur6ukoLA9u_dY9_x9jve00tKXIEd5Xh8XlWnbNs"
    // второй комплект ключей
    //static let accessKey: String = "tzPGvK_pDkpzEqO4Uet_XoNyYKV2YVB-yFshBuCxAXA"
    //static let secretKey: String = "49o8owfzyrZeBA7dcNh1CvAaufqg6cBAd4U61xlMxvo"
    static let redirectURI: String = "urn:ietf:wg:oauth:2.0:oob"
    static let accessScope: String = "public+read_user+write_likes"
    static let authURLString = "https://unsplash.com/oauth/authorize"
    static let authNativeURLString: String = "/oauth/authorize/native"
    static let authTokenURLString = "https://unsplash.com/oauth/token"
    static let grantType: String = "authorization_code"
    static let codeString = "code"
}
