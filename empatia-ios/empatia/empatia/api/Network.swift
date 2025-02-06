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
    private(set) lazy var apollo = ApolloClient(url: URL(string: "http://localhost:8080/graphql")!)
}

