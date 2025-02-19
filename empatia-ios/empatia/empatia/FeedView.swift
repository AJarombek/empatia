//
//  FeedView.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/5/25.
//

import SwiftUI

struct FeedView: View {
    @StateObject private var viewModel = FeedViewModel()
    @StateObject private var userViewModel = UserViewModel()
    
    var body: some View {
        List(viewModel.posts ?? [], id: \.?.id) { post in
            if let post = post {
                VStack(alignment: .leading) {
                    Text(post.title)
                        .font(.headline)
                    Text(post.username)
                        .font(.subheadline)
                    Text(post.content ?? "")
                        .font(.body)
                }
            }
        }
        .onAppear {
            viewModel.fetchPosts()
            userViewModel.loadUser(username: "andy")
        }
    }
}

#Preview {
    FeedView()
}
