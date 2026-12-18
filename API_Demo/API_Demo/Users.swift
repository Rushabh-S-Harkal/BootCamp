//
//  Users.swift
//  API_Demo
//
//  Created by Anushree_Aarshabh on 06/12/26.
//

import Foundation

struct User: Codable,Identifiable {
    let id:Int
    let name:String
    let email:String
}
