//
//  FeedViewModel.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/6/25.
//

import SwiftUI
import EmpatiaAPI

class FeedViewModel: ObservableObject {
    @Published var posts: [FetchPostsQuery.Data.Post?]? = nil
    
    func fetchPosts() {
        Network.shared.apollo.fetch(query: FetchPostsQuery()) { [weak self] result in
            switch result {
            case .success(let graphQLResult):
                print("FetchPostsQuery successful")
                print(graphQLResult)
                if let posts = graphQLResult.data?.posts {
                    print("Received Posts \(posts)")
                    DispatchQueue.main.async {
                        self?.posts = posts
                    }
                }
            case .failure(let error):
                print("Error: \(error)")
            }
        }
    }
}
