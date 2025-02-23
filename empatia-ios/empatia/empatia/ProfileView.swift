//
//  ProfileView.swift
//  empatia
//
//  Created by Andrew Jarombek on 2/21/25.
//

import SwiftUI

struct ProfileView: View {
    @ObservedObject var userViewModel: UserViewModel
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                profileHeader
            }
            .padding()
        }
    }
    
    private var profileHeader: some View {
        HStack(spacing: 20) {
            if let user = userViewModel.user {
                AsyncImage(url: URL(string: user.avatarUri ?? "")) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 100, height: 100)
                        .clipShape(Circle())
                } placeholder: {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 100, height: 100)
                        .foregroundColor(.gray)
                }
                
                VStack(alignment: .leading) {
                    Text("\(user.firstName ?? "") \(user.lastName ?? "")")
                        .font(.title)
                    Text(user.location ?? "")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

#Preview {
    ProfileView(userViewModel: UserViewModel())
}
