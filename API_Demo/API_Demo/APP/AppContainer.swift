//
//  APpContainer.swift
//  API_Demo
//
//  Created by Anushree_Aarshabh on 06/12/26.
//

import Foundation

@MainActor
final class AppContainer {

    lazy var userViewModel: UserViewModel = {

        let apiService = UserAPIService()

        let repository = UserRepository(
            apiService: apiService
        )

        let useCase = FetchUsersUseCase(
            repository: repository
        )

        let viewModel = UserViewModel(
            fetchUsersUseCase: useCase
        )

        return viewModel
    }()
}
