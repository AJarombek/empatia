//
//  Network.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/5/25.
//

import Apollo
import Foundation

class Network {
    static let shared = Network()
    let ipAddress = "169.254.29.144"
    private(set) lazy var apollo = ApolloClient(url: URL(string: "http://\(ipAddress):8080/graphql")!)
}

