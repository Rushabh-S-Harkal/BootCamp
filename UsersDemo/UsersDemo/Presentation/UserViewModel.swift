//
//  UserViewModel.swift
//  UsersDemo
//
//  Created by Anushree_Aarshabh on 14/12/26.
//

import Foundation

@MainActor

final class UserViewModel : ObservableObject {
    
    @Published var users:[User] = []
    @Published var errorMessage: String?
    @Published var status: UserViewStatus = .idle
    @Published var userProfile: User?
    @Published var posts:[Post] = []
    private var userRepository : UserRepository
    private var fetchTask: Task<Void,Never>?
    // Stored property
     private var currentRequestID = UUID()
//    var status:UserViewStatus = .idle
    init(userRepository:UserRepository){
        self.userRepository = userRepository
    }
    
//    private let apiService = UserAPIService()
    
    func loadUsers()  {
        
        fetchTask?.cancel()
        
        // Generate a unique ID for this request
          let requestID = UUID()

          // Store the latest request ID
          currentRequestID = requestID
        
        fetchTask = Task{
            
        status = .loading
            
        do{
            print("API Request Started")
//            try await Task.sleep(for: .seconds(2))
//            // users = try await apiService.fetchUsers()
//            print("Sleep Completed")
            print("Before API await")

            let response = try await userRepository.fetchUser()
            print("Repository Returned Successfully")
            print("after API await")

            try Task.checkCancellation()
            
            print("API Request Completed")
            // Check whether this is still the latest request
                    guard requestID == currentRequestID else {
                        print("Ignoring stale API response")
                        return
                    }
            users = response
            
            status = .success(users)
            print("Users updated:", users.count)
        }
      
        catch let APIError.serverError(code){
            print("APIerror defined in viewmodel \(String(describing: errorMessage))",APIError.serverError)
            errorMessage = "Server Error \(code)"
            status = .failure(errorMessage ?? "Error")
        }
            catch let error as URLError{
                
                // Ignore cancellation errors
                              if error.code == .cancelled {
                                  print("URLSession request cancelled")
                                  return
                              }

                              // Ignore errors from older requests
                              guard requestID == currentRequestID else {
                                  return
                              }

                
                errorMessage = "\(error)"
                
                status = .failure(errorMessage!)
                
                print("URL Error: property but Actual error type is Cancellation from URLSession urlerror.cancelled", error)
            }
        catch let error as APIError {
            
            
            errorMessage = error.errorDescription
            
            status = .failure(errorMessage!)
            
            print("API Error: property but Actual error type is urlerror", error.errorDescription ?? "Unknown error")
            
        }
        catch is CancellationError {
            print("API Task cancelled")
        }
        catch{
            errorMessage = error.localizedDescription
            status = .failure(errorMessage!)
            print("API Error defined in viewmodel:", error.localizedDescription)
        }
            
    }
    }
    
    func loadUsersDetails() {
        fetchTask?.cancel()
        
        fetchTask =  Task {
            status = .loading
            
            do{
                print("Profile and Post API started")
                
                let (profile, fetchedPost) = try await userRepository.fetchUserDetail()
                
                try Task.checkCancellation()
                
                userProfile = profile
                posts = fetchedPost
                
                status = .success(users)
                
                print("Profile \(profile.name)")
                print("Post count \(fetchedPost.count)")
                
            }
            catch is CancellationError{
                print("User details request cancelled")
            }
            catch{
                errorMessage  = error.localizedDescription
                status = .failure(errorMessage ?? "Generic Error")
                
                print("Usr Details Api Error: \(error)")
            }
        }
    }
}
