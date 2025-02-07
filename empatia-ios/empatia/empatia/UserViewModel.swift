//
//  UserViewModel.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/7/25.
//

import SwiftUI
import EmpatiaAPI

class UserViewModel: ObservableObject {
    @Published var user: GetUserQuery.Data.User? = nil
    
    func fetchUser(username: String) {
        Network.shared.apollo.fetch(query: GetUserQuery(username: username)) { result in
            switch result {
            case .success(let graphQLResult):
                if let user = graphQLResult.data?.user {
                    self.saveUserLocally(user)
                }
            case .failure(let error):
                print("Error: \(error)")
            }
        }
    }
    
    func saveUserLocally(_ user: GetUserQuery.Data.User) {
        let userData: [String: Any] = [
            "username": user.username,
            "firstName": user.firstName,
            "lastName": user.lastName ?? "",
            "email": user.email,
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
}
