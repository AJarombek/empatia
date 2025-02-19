//
//  WelcomeView.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/5/25.
//

import SwiftUI

struct WelcomeView: View {
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Empatia")
                .font(.largeTitle)
                .fontWeight(.bold)
            Button("Get Started") {
                path.append("MainTabView")
                print("Let's get it started, in heerrreee")
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
    }
}

#Preview {
    WelcomeView(path: .constant(NavigationPath()))
}
