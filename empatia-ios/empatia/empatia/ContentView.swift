//
//  ContentView.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/5/25.
//

import SwiftUI

struct ContentView: View {
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            WelcomeView(path: $path)
                .navigationDestination(for: String.self) { _ in
                    VStack {
                        HeaderView()
                        MainTabView()
                    }
                    .navigationBarBackButtonHidden(true)
                }
        }
    }
}

#Preview {
    ContentView()
}
