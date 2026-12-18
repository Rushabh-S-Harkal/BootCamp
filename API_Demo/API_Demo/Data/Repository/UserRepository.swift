//
//  UserRepository.swift
//  API_Demo
//
//  Created by Anushree_Aarshabh on 06/12/26.
//

import Foundation

final class UserRepository:UserRepositoryProtocol{
 
    private let apiService:UserAPIServiceProtocol
    
    init(apiService: UserAPIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchUsers() async throws -> [User] {
        return try await apiService.fetchUsers()
    }
    
}
