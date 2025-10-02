//
//  RepositoryRowView.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 01.10.25.
//

import SwiftUI

struct RepositoryRowView: View {
    var repo: GitHubRepo
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(repo.name)
                .font(.headline)
            if let description = repo.description {
                Text(description)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            Link(repo.html_url.absoluteString, destination: repo.html_url)
                .font(.caption2)
                .foregroundColor(.blue)
        }
    }
}

#Preview {
    RepositoryRowView(repo: GitHubRepo(id: 1, name: "Test Repo", html_url: URL(string: "http://www.google.com")!, description: "Test description"))
}
