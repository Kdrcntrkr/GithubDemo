//
//  SearchUsersResponse.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 30.09.25.
//

import Foundation

struct SearchUsersResponse: Codable {
    let total_count: Int
    let incomplete_results: Bool
    let items: [GitHubUser]
}
