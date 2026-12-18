//
//  FetchUsersUseCaseProtocol.swift
//  API_Demo
//
//  Created by Anushree_Aarshabh on 06/12/26.
//

import Foundation
protocol FetchUsersUsecaseProtocol {
    func execute() async throws -> [User] 
}
