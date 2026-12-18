//
//  UsersDemoApp.swift
//  API_Demo
//
//  Created by Anushree_Aarshabh on 06/12/26.
//

import Foundation
import SwiftUI

@MainActor
@main
struct API_DemoApp: App {

    private let container = AppContainer()

    var body: some Scene {

        WindowGroup {
            UserView(
                viewModel: container.userViewModel
            )
        }
    }
}
