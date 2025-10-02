//
//  UserProfileDetailView.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 01.10.25.
//

import SwiftUI

struct UserProfileDetailView: View {
    var user: GitHubUser
    
    var body: some View {
        HStack {
            AsyncImage(url: user.avatar_url) { image in
                image.resizable()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 80, height: 80)
            .clipShape(Circle())
            
            VStack(alignment: .leading) {
                Text(user.login)
                    .font(.title)
                Link(user.html_url.absoluteString, destination: user.html_url)
                    .font(.caption)
                    .foregroundColor(.blue)
            }
            Spacer()
        }
    }
}

#Preview {
    let user = GitHubUser(
        id: 1,
        login: "octocat",
        avatar_url: URL(string: "https://avatars.githubusercontent.com/u/1?v=4")!,
        html_url: URL(string: "https://github.com/octocat")!
    )
    return UserProfileDetailView(user: user)
}
