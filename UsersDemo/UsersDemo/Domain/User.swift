//
//  User.swift
//  UsersDemo
//
//  Created by Anushree_Aarshabh on 14/12/26.
//

import Foundation

struct User: Decodable, Identifiable {
    
    let id: Int
    let name: String
    let email: String
    let phone: String?
    
}
