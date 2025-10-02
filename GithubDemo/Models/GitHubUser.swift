//
//  GitHubUser.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 30.09.25.
//

import Foundation

struct GitHubUser: Codable, Identifiable, Equatable, Hashable {
    let id: Int
    let login: String
    let avatar_url: URL
    let html_url: URL
}
