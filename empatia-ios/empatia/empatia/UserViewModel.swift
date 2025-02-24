//
//  UserViewModel.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/7/25.
//

import SwiftUI
import EmpatiaAPI

class UserViewModel: ObservableObject {
    @Published var user: User?
    
    func loadUser(username: String) {
        if let storedUser = loadUserFromLocal() {
            self.user = storedUser
        } else {
            fetchUser(username: username)
        }
    }
    
    func fetchUser(username: String) {
        Network.shared.apollo.fetch(query: GetUserQuery(username: username)) { [weak self] result in
            switch result {
            case .success(let graphQLResult):
                if let apiUser = graphQLResult.data?.user {
                    let user = User(from: apiUser)
                    DispatchQueue.main.async {
                        self?.user = user
                        self?.saveUserLocally(user)
                    }
                }
            case .failure(let error):
                print("Error: \(error)")
            }
        }
    }
    
    func saveUserLocally(_ user: User) {
        let userData: [String: Any] = [
            "username": user.username,
            "firstName": user.firstName ?? "",
            "lastName": user.lastName ?? "",
            "email": user.email ?? "",
            "phone": user.phone ?? "",
            "avatarUri": user.avatarUri ?? "",
            "expirationDate": Date().addingTimeInterval(30 * 24 * 60 * 60) // 30 days from now
        ]
        
        UserDefaults.standard.set(userData, forKey: "storedUserData")
    }
    
    func loadUserFromLocal() -> User? {
        guard let userData = UserDefaults.standard.dictionary(forKey: "storedUserData"),
              let expirationDate = userData["expirationDate"] as? Date,
              expirationDate > Date() else {
            return nil
        }
        
        return User(from: userData)
    }
    
    func removeUser() {
        UserDefaults.standard.removeObject(forKey: "storedUserData")
        UserDefaults.standard.synchronize()
        self.user = nil
    }
}
