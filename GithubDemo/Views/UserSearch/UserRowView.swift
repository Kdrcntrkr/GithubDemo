//
//  UserRowView.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 01.10.25.
//

import SwiftUI

struct UserRowView: View {
    var user: GitHubUser
    
    var body: some View {
        HStack {
            AsyncImage(url: user.avatar_url) { image in
                image.resizable()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 40, height: 40)
            .clipShape(Circle())
            
            VStack(alignment: .leading) {
                Text(user.login)
                    .font(.headline)
                Text(user.html_url.absoluteString)
                    .font(.caption2)
                    .foregroundColor(.blue)
            }
        }
    }
}

#Preview {
    UserRowView(user: GitHubUser(id: 1, login: "Test User", avatar_url: URL(string: "https://gravatar.com/avatar/0d44338ac15563d9dbd05857ccc9a879?s=400&d=robohash&r=x")!, html_url: URL(string: "https://github.com")!))
}
