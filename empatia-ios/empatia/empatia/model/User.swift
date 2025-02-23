//
//  User.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/7/25.
//

import EmpatiaAPI

struct User {
    let username: String
    let firstName: String?
    let lastName: String?
    let location: String?
    let email: String?
    let phone: String?
    let avatarUri: String?
    
    init(from apiUser: GetUserQuery.Data.User) {
        self.username = apiUser.username
        self.firstName = apiUser.firstName
        self.lastName = apiUser.lastName
        self.location = apiUser.location
        self.email = apiUser.email
        self.phone = apiUser.phone
        self.avatarUri = apiUser.avatarUri
    }
    
    init?(from userData: [String: Any]) {
        guard let username = userData["username"] as? String else { return nil }
        
        self.username = username
        self.firstName = userData["firstName"] as? String
        self.lastName = userData["lastName"] as? String
        self.location = userData["location"] as? String
        self.email = userData["email"] as? String
        self.phone = userData["phone"] as? String
        self.avatarUri = userData["avatarUri"] as? String
    }
}
