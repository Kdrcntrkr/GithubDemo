//
//  MockGHManager.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 01.10.25.
//

import Foundation

class MockGHManager: GHManagerProtocol {
    func fetchUsers(searchText: String) async throws -> [GitHubUser] {
        [GitHubUser(id: 1, login: "Test User", avatar_url: URL(string: "https://gravatar.com/avatar/0d44338ac15563d9dbd05857ccc9a879?s=400&d=robohash&r=x")!, html_url: URL(string: "https://www.google.com")!)]
    }
    
    func fetchPublicRepos(for username: String) async throws -> [GitHubRepo] {
        [GitHubRepo(id: 1, name: "Test Repo", html_url: URL(string: "https://www.google.com")!, description: "Testing purpose")]
    }
}
