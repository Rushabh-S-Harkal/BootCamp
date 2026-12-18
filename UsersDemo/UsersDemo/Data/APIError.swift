//
//  APIError.swift
//  UsersDemo
//
//  Created by Anushree_Aarshabh on 14/12/26.
//

import Foundation

enum APIError : Error {
    case invalidURL
    case invalidResponse
    case serverError(statusCode:Int)
    case decodingFailed
    case networkError
    
    var errorDescription: String? {
           switch self {
           case .invalidURL:
               return "Invalid API URL."

           case .invalidResponse:
               return "Invalid response."

           case .serverError(let code):
               return "Server returned error: \(code)"

           case .decodingFailed:
               return "Decoding failed."
               
           case .networkError:
               return "Network error"
           }
       }
}

enum UserViewStatus {
    case idle
    case loading
    case success([User])
    case failure(String)
    
    var isLoading: Bool {
         if case .loading = self {
             return true
         }
         return false
     }
}
