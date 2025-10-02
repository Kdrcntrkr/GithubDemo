//
//  Request.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 30.09.25.
//

import Foundation

protocol Request {
    var baseURL: String { get }
    var endpoint: String { get }
    var method: String { get }
    var headers: [String: String]? { get }
    var body: Data? { get }
}
