//
//  FeedView.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/5/25.
//

import SwiftUI

struct FeedView: View {
    @ObservedObject var userViewModel: UserViewModel
    @StateObject private var feedViewModel = FeedViewModel()
    
    var body: some View {
        List(feedViewModel.posts ?? [], id: \.?.id) { post in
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
            feedViewModel.fetchPosts()
        }
    }
}

#Preview {
    FeedView(userViewModel: UserViewModel())
}
