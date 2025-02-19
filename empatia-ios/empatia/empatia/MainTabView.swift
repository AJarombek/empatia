//
//  MainTabView.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/15/25.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            FeedView()
                .tabItem {
                    Label("Feed", systemImage: "list.bullet")
                }
            
            Text("Create Post")
                .tabItem {
                    Label("Create Post", systemImage: "plus.square")
                }
            
            Text("Profile")
                .tabItem {
                    Label("Profile", systemImage: "person.circle")
                }
        }
    }
}

#Preview {
    MainTabView()
}
