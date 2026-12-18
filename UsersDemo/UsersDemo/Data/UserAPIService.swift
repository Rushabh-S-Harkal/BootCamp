////
////  UserAPIService.swift
////  UsersDemo
////
////  Created by Anushree_Aarshabh on 14/12/26.
////  https://jsonplaceholder.typicode.com/users?utm_source=chatgpt.com
//
//import Foundation
//
//final class APIService {
//    func fetchUser() async throws -> [User] {
//
//        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else {
//            throw APIError.invalidResponse
//        }
//
//        let (data,response) = try await URLSession.shared.data(from: url)
//
//        guard let httpResponse = response as? HTTPURLResponse else {
//            throw APIError.invalidResponse
//        }
//
//        guard (200...299).contains(httpResponse.statusCode) else{
//            throw APIError.serverError(httpResponse.statusCode)
//        }
//
//        let users = try JSONDecoder().decode([User].self, from: data)
//
//        return users
//    }
//}

import Foundation

class UserAPIService {
    private let url = URL(string: "https://jsonplaceholder.typicode.com/users")
    
    func fetchUsers() async throws -> [User] {
        
        
        do{
            guard let url = url else{
                print("invalidURL defined in api service",APIError.invalidURL)
                throw APIError.invalidURL
            }
            
            let (data,response) = try await URLSession.shared.data(from: url)
            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                print("invalidResponse defined in api service",APIError.invalidResponse)
                throw APIError.invalidResponse
            }
            
            let users = try JSONDecoder().decode([User].self, from: data)
            return users
        }
        catch let error as APIError{
            print("APIService error type:", type(of: error))
            print("URLError defined in api service",error)
            throw error
        }
        catch let error as DecodingError{
            print("APIService error type:", type(of: error))
            print("DecodingError defined in api service",error)
            throw error
        }
        catch{
            print("APIService error type:", type(of: error))
            print("Catch generic error defined in api service",error)
            throw error
        }
    }
    
    func fetchUser(id: Int) async throws -> User {
        let urlString = "https://jsonplaceholder.typicode.com/users/\(id)"
        
        guard let url = URL(string: urlString) else{
            throw APIError.invalidURL
        }
        
        let(data,response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else{
            throw APIError.invalidResponse
        }
        
        return try JSONDecoder().decode(User.self, from: data)
    }
    
    func fetchPosts(userId: Int) async throws -> [Post] {
        let urlString = "https://jsonplaceholder.typicode.com/posts?userId=\(userId)"
        
        guard let url = URL(string: urlString) else {
            throw APIError.invalidURL
        }
        
        let (data,response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw APIError.invalidResponse
        }
        
        return try JSONDecoder().decode([Post].self, from: data)
    }
    
}
