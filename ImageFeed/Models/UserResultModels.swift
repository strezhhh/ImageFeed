//
//  UserResult.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 29.11.2026.
//

import Foundation

struct UserResult: Codable {
    let profileImage: ProfileImage
    private enum CodingKeys: String, CodingKey {
        case profileImage = "profile_image"
    }
}
