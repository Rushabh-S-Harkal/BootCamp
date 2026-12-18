//
//  Post.swift
//  UsersDemo
//
//  Created by Anushree_Aarshabh on 17/12/26.
//

import Foundation


struct Post: Codable, Identifiable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
    
}
