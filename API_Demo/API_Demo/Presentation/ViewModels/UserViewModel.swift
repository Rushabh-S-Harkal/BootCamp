//
//  UserViewModel.swift
//  API_Demo
//
//  Created by Anushree_Aarshabh on 06/12/26.
//

import Foundation

@MainActor
final class UserViewModel: ObservableObject{
    @Published var users: [User] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let fetchUsersUseCase : FetchUsersUsecaseProtocol
    init(isLoading: Bool = false, errorMessage: String? = nil, fetchUsersUseCase: FetchUsersUsecaseProtocol) {
        self.isLoading = isLoading
        self.errorMessage = errorMessage
        self.fetchUsersUseCase = fetchUsersUseCase
    }
    func loadUsers() async{
        isLoading = true
        errorMessage = nil
        
        defer {
            isLoading = false
        }
        
        do{
            users = try await fetchUsersUseCase.execute()
        }
        catch{
            errorMessage = error.localizedDescription
        }
    }
}
