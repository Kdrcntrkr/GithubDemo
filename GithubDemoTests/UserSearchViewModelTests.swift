//
//  UserSearchViewModelTests.swift
//  GithubDemoTests
//
//  Created by Kadircan Türker on 01.10.25.
//

import XCTest
import Combine
@testable import GithubDemo

@MainActor
final class UserSearchViewModelTests: XCTestCase {

    enum Response {
        case success
        case failure
    }
    
    enum MockError: LocalizedError {
        case failed
        var errorDescription: String? { "Mock failure" }
    }
    
    class MockUserSearchRepository: SearchUsersServiceProtocol {
        var response: Response = .success
        
        func fetchUsers(searchText: String) async throws -> [GitHubUser] {
            switch response {
            case .success:
                return [GitHubUser(
                    id: 1,
                    login: "Test User",
                    avatar_url: URL(string: "https://www.google.com")!,
                    html_url: URL(string: "https://www.google.com")!
                )]
            case .failure:
                throw MockError.failed
            }
        }
    }

    func test_fetchUsers_onSuccess() async throws {
        let viewModel = UserSearchViewModel(service: MockUserSearchRepository())
        viewModel.searchText = "test"

        await viewModel.search()

        XCTAssertEqual(viewModel.users.count, 1)
        XCTAssertEqual(viewModel.users.first?.login, "Test User")
    }
    
    func test_fetchUsers_onFailure() async throws {
        let mockRepo = MockUserSearchRepository()
        mockRepo.response = .failure
        let viewModel = UserSearchViewModel(service: mockRepo)
        viewModel.searchText = "test"
                
        await viewModel.search()
                
        XCTAssertEqual(viewModel.errorMessage, "Mock failure")
        XCTAssertTrue(viewModel.users.isEmpty)
        XCTAssertFalse(viewModel.isLoading)
    }
    
}
