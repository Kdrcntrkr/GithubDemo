//
//  GHManagerTests.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 01.10.25.
//

import XCTest
@testable import GithubDemo

final class GHManagerTests: XCTestCase {
    enum ResponseType {
        case users
        case details
    }
    
    class MockNetworkClient: NetworkClientProtocol {
        var responseType: ResponseType = .users
        
        func sendRequest<T>(request: any GithubDemo.Request) async throws -> T where T : Decodable {
            switch responseType {
            case .users: SearchUsersResponse(total_count: 1, incomplete_results: false, items: [GitHubUser(id: 1, login: "Test User", avatar_url: URL(string: "https://www.google.com")!, html_url: URL(string: "https://www.google.com")!)]) as! T
            case .details: [GitHubRepo(id: 1, name: "Test Repo", html_url: URL(string: "https://www.google.com")!, description: "Test Description")] as! T
            }
        }
        
        
    }

    func test_searchUsers_verifyResponse() async throws {
        let mockNetworkClient = MockNetworkClient()
        let manager = await GHManager(networkClient: mockNetworkClient)
        
        let users = try await manager.fetchUsers(searchText: "Test")
        XCTAssertEqual(users.count, 1)
        
        let username = await users.first?.login
        XCTAssertEqual(username, "Test User")
    }
    
    func test_fetchRepos_verifyResponse() async throws {
        let mockNetworkClient = MockNetworkClient()
        mockNetworkClient.responseType = .details
        let manager = await GHManager(networkClient: mockNetworkClient)
        
        let repos = try await manager.fetchPublicRepos(for: "Test")
        XCTAssertEqual(repos.count, 1)
        
        let reponame = await repos.first?.name
        XCTAssertEqual(reponame, "Test Repo")
    }

}
