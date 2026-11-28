//
//  API&Endpoints.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 28.11.2026.
//

import Foundation

// API и эндпоинты
struct APIConfiguration {
    let defaultBaseURLString: String
    let authNativeURLString: String
    let profileDetailsPath: String
    let profileImagePath: String
    let photosPath: String
    let defaultPerPage: Int
    let likePath: String
    
    
    init(
        defaultBaseURLString: String,
        authNativeURLString: String,
        profileDetailsPath: String,
        profileImagePath: String,
        photosPath: String,
        defaultPerPage: Int,
        likePath: String,
    ) {
        self.defaultBaseURLString = defaultBaseURLString
        self.authNativeURLString = authNativeURLString
        self.profileDetailsPath = profileDetailsPath
        self.profileImagePath = profileImagePath
        self.photosPath = photosPath
        self.defaultPerPage = defaultPerPage
        self.likePath = likePath
    }
    
    func likePhotoPath(photoID: String) -> String {
        "\(self.photosPath)\(photoID)\(self.likePath)"
    }
    
    static var standard: APIConfiguration {
        return APIConfiguration (
            defaultBaseURLString: ConstantsAPIConfiguration.defaultBaseURLString,
            authNativeURLString: ConstantsAPIConfiguration.authNativeURLString,
            profileDetailsPath: ConstantsAPIConfiguration.profileDetailsPath,
            profileImagePath: ConstantsAPIConfiguration.profileImagePath,
            photosPath: ConstantsAPIConfiguration.photosPath,
            defaultPerPage: ConstantsAPIConfiguration.defaultPerPage,
            likePath: ConstantsAPIConfiguration.likePath,
        )
    }
}
