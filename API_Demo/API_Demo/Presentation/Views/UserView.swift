//
//  UserView.swift
//  API_Demo
//
//  Created by Anushree_Aarshabh on 06/12/26.
//

import Foundation
import SwiftUI

struct UserView: View {

    @StateObject private var viewModel: UserViewModel

    init(viewModel: UserViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {

        NavigationStack {

            Group {

                if viewModel.isLoading {

                    ProgressView("Loading users...")

                } else if let error = viewModel.errorMessage {

                    VStack(spacing: 12) {

                        Text(error)
                            .foregroundStyle(.red)

                        Button("Retry") {
                            Task {
                                await viewModel.loadUsers()
                            }
                        }
                    }

                } else if viewModel.users.isEmpty {

//                    ContentUnavailableView(
//                        "No Users",
//                        systemImage: "person.2",
//                        description: Text("No users found.")
//                    )

                } else {

                    List(viewModel.users) { user in

                        VStack(alignment: .leading, spacing: 5) {

                            Text(user.name)
                                .font(.headline)

                            Text(user.email)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("aarshabh")
        }
        .task {
            await viewModel.loadUsers()
        }
    }
}
