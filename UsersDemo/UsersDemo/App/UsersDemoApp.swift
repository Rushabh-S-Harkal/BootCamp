//
//  UsersDemoApp.swift
//  UsersDemo
//
//  Created by Anushree_Aarshabh on 14/12/26.
//

import SwiftUI

@main
struct UsersDemoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: UserViewModel(userRepository: UserAPIRepositoryImpl(apiService: UserAPIService())))
        }
    }
}

