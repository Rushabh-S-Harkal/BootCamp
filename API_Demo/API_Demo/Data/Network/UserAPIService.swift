//
//  UserAPIService.swift
//  API_Demo
//
//  Created by Anushree_Aarshabh on 06/12/26.
//

import Foundation

final class UserAPIService : UserAPIServiceProtocol {
    func fetchUsers() async throws -> [User] {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else {
            throw APIError.invalidUrl
        }
        
        let(data,response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else{
            throw APIError.httpError(httpResponse.statusCode)
        }
        
        guard !data.isEmpty else{
            throw APIError.invalidData
        }
        
        do{
            return try JSONDecoder().decode([User].self, from: data)
        }
        catch{
            throw APIError.decodingError
        }
        
    }
}
