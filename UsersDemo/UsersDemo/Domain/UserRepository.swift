//
//  UserRepository.swift
//  UsersDemo
//
//  Created by Anushree_Aarshabh on 14/12/26.
//

import Foundation

protocol UserRepository {
    func fetchUser() async throws -> [User]
    func fetchUser(id: Int) async throws -> User
    func fetchPosts(userId: Int) async throws -> [Post]
    func fetchUserDetail() async throws -> (User,[Post])
}
