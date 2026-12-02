//
//  AuthHelperProtocol.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 29.11.2026.
//

import Foundation

protocol AuthHelperProtocol {
    func authRequest() -> URLRequest?
    func code(from url: URL) -> String?
}
