//
//  ContentView.swift
//  UsersDemo
//
//  Created by Anushree_Aarshabh on 14/12/26.
//

import SwiftUI

struct ContentView: View {
  let service = UserAPIService()
    @State private var users: [User] = []
    @State private var status = "Tap fetch Users"
    @StateObject var viewModel : UserViewModel

//    private var userService = APIService()
    var body: some View {
        VStack {
            Text(status)
            Button("Fetch Users"){
              //  fetchUsers()
                Task{
////                    users =  try await userService.fetchUser()
//                  //  await viewModel.loadUsers()
//                    let users = try await service.fetchUsers()
//                    viewModel.users = users
//
//                    print(users)
                     viewModel.loadUsers()
                    status = "\(viewModel.users.count)"
                    
                }
            }
            Button("Load profile and posts"){
                viewModel.loadUsersDetails()
            }
            
            if let profile = viewModel.userProfile{
                Text(profile.name)
            }
            
            List(viewModel.posts) { post in
                VStack(alignment: .leading,
                       spacing: 8) {
                    Text(post.title)
                    Text(post.body)
                }
            }
            
            //.disabled(viewModel.status.isLoading)
            NavigationStack {
                switch viewModel.status {
                case .idle:
                    Text("Initial State")
                case .success(let users):
                    List(users, id: \.id) { user in
                        VStack(alignment: .leading){
                            Text(user.name)
                                .font(.headline)
                            Text(user.email)
                                .font(.subheadline)
                            Text(user.phone ?? "Phone unavailable")
                                .font(.caption)
                        }
                    }.alert(
                        "API Error",
                        isPresented: Binding(
                            get: { viewModel.errorMessage != nil },
                            set: { if !$0 { viewModel.errorMessage = nil } }
                        )
                    ) {
                        Button("OK", role: .cancel) {
                            viewModel.errorMessage = nil
                        }
                    } message: {
                        Text(viewModel.errorMessage ?? "")
                    }
                case .loading:
                    // LOADING STATE
               
                                ProgressView("Loading users...")
                                    .progressViewStyle(.circular)
                case .failure(let error):
                    Text(error)
                }
            }
        }
        .padding()
    }
    
    
    func fetchUsers() {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users?utm_source=chatgpt.com")
        else{
            return
        }
        
        URLSession.shared.dataTask(with: url) {
            data,response,error in
            
            if let error = error{
                DispatchQueue.main.async {
                    status = error.localizedDescription
                }
                
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode)
            else{
                DispatchQueue.main.async {
                    status = "Invalid HTTP response"
                }
                
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async {
                    status = "No response data"
                }
                
                return
            }
            
            do {
                let decodedUsers = try JSONDecoder().decode([User].self, from: data)
                
                DispatchQueue.main.async {
                    users = decodedUsers
                    status = "Users Loaded: \(decodedUsers.count)"
                }
            }
            catch{
                DispatchQueue.main.async {
                    status =  "Decoding error: \(error.localizedDescription)"
                }
            }
        }.resume()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView(viewModel: UserViewModel(userRepository: UserAPIRepositoryImpl(apiService: UserAPIService())))
    }
}
