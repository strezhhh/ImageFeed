//
//  NotworkError.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 28.11.2026.
//

import Foundation

enum NetworkError: Error {
    case httpStatusCode(Int)
    case urlRequestError(Error)
    case urlSessionError
    case invalidRequest
    case decodingError(Error)
    case codeError
    case tokenMissing
    case selfMissing
    case otherError
}
