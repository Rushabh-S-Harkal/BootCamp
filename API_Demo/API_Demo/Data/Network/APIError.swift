//
//  APIError.swift
//  API_Demo
//
//  Created by Anushree_Aarshabh on 06/12/26.
//

import Foundation

enum APIError{
    case invalidUrl
    case invalidResponse
    case invalidData
    case httpError(Int)
    case decodingError
}


extension APIError:LocalizedError {
    var errorDescription: String? {
        switch self {
        case .invalidUrl:
            return "invalid URL"
        case .invalidResponse:
            return "invalid server response"
        case .invalidData:
            return "no data received"
        case .httpError(let statusCode):
            return "server returned error \(statusCode)"
        case .decodingError:
            return "unable to decode server response"
        }
    }
}
