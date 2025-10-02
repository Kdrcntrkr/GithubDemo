//
//  SearchUsersRequest.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 30.09.25.
//

import Foundation

struct SearchUsersRequest: Request {
    let query: String

    var baseURL: String { "https://api.github.com" }
    var endpoint: String { "/search/users?q=\(query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")" }
    var method: String { "GET" }
    var headers: [String : String]? { nil }
    var body: Data? { nil }
}
