//
//  UserAPIProtocolService.swift
//  API_Demo
//
//  Created by Anushree_Aarshabh on 06/12/26.
//

import Foundation
protocol UserAPIServiceProtocol {
    func fetchUsers() async throws -> [User]
}
