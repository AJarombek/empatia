//
//  MainTabView.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/15/25.
//

import SwiftUI

struct MainTabView: View {
    @StateObject private var userViewModel = UserViewModel()
    
    var body: some View {
        TabView {
            FeedView(userViewModel: userViewModel)
                .tabItem {
                    Label("Feed", systemImage: "list.bullet")
                }
            
            Text("Create Post")
                .tabItem {
                    Label("Create Post", systemImage: "plus.square")
                }
            
            ProfileView(userViewModel: userViewModel)
                .tabItem {
                    Label("Profile", systemImage: "person.circle")
                }
        }
        .onAppear {
            userViewModel.loadUser(username: "andy")
        }
    }
}

#Preview {
    MainTabView()
}
