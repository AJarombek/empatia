//
//  HeaderView.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/24/25.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        HStack {
            // Left side icons
            HStack(spacing: 20) {
                Image(systemName: "person.circle")
                Image(systemName: "magnifyingglass")
            }
            
            Spacer()
            
            // Centered text
            Text("Empatia")
                .font(.headline)
            
            Spacer()
            
            // Right side icons
            HStack(spacing: 20) {
                Image(systemName: "gear")
                Image(systemName: "bell")
            }
        }
        .padding()
        .background(Color.blue.opacity(0.2))
    }
}

#Preview {
    HeaderView()
}
