//
//  UserAPIRepositoryImpl.swift
//  UsersDemo
//
//  Created by Anushree_Aarshabh on 14/12/26.
//

import Foundation

class UserAPIRepositoryImpl : UserRepository {

    private let apiService: UserAPIService
    
    init(apiService:UserAPIService){
        self.apiService = apiService
    }
    
    func fetchUser() async throws -> [User] {
        print("Repository: Entered")
        do{
            return try await apiService.fetchUsers()
        }
        catch is CancellationError {
            
            print("Repository: Task cancellation received")
            throw CancellationError()
            
        }
        catch let error as APIError{
            throw error
        }
        catch let error as URLError{
            if error.code == .cancelled {
                  print("Repository: URLSession request cancelled")
                  throw CancellationError()
              }
            print("Repository received:", error.code)
            throw APIError.networkError
        }
        catch let error as DecodingError{
            print("Repository received:", error)
            throw APIError.decodingFailed
            
        }
        catch{
            throw error
        }
    }
    
    func fetchUser(id: Int) async throws -> User {
        return try await apiService.fetchUser(id: id)
    }
    
    func fetchPosts(userId: Int) async throws -> [Post] {
        return try await apiService.fetchPosts(userId: userId)
    }
    
    func fetchUserDetail() async throws -> (User,[Post]) {
        async let profile = apiService.fetchUser(id: 1)
        async let posts = apiService.fetchPosts(userId: 1)
        
        let result = try await (profile,posts)
        
        return result
    }
}
