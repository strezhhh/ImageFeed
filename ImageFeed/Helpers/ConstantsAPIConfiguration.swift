//
//  ConstantsAPIConfiguration.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 28.11.2026.
//

import Foundation

enum ConstantsAPIConfiguration {
    static let defaultBaseURLString: String = "https://api.unsplash.com"
    static let authNativeURLString: String = "/oauth/authorize/native"
    static let profileDetailsPath = "/me"
    static let profileImagePath = "/users/"
    static let photosPath = "/photos/"
    static let defaultPerPage: Int = 10
    static let likePath = "/like"
}
