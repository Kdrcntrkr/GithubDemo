//
//  UserDetailViewModelTests.swift
//  GithubDemoTests
//
//  Created by Kadircan Türker on 01.10.25.
//

import XCTest
@testable import GithubDemo

@MainActor
final class UserDetailViewModelTests: XCTestCase {

    enum Response {
        case success
        case failure
    }
    
    enum MockError: LocalizedError {
        case failed
        var errorDescription: String? { "Mock failure" }
    }
    
    class MockUserDetailRepository: UserReposServiceProtocol {
        var response: Response = .success
        
        func fetchPublicRepos(for username: String) async throws -> [GitHubRepo] {
            switch response {
            case .success:
                [GitHubRepo(id: 1,
                            name: "Test Repo",
                            html_url: URL(string: "https://www.google.com")!,
                            description: "Test Description")
                ]
            case .failure:
                throw MockError.failed
            }
        }
    }
    
    func test_fetchRepos_onSuccess() async throws {
        let viewModel = UserDetailViewModel(user: GitHubUser(
            id: 1,
            login: "Test User",
            avatar_url: URL(string: "https://www.google.com")!,
            html_url: URL(string: "https://www.google.com")!
        ), service: MockUserDetailRepository())
        
        await viewModel.loadRepos()
        
        XCTAssertEqual(viewModel.repos.count, 1)
        XCTAssertEqual(viewModel.repos.first?.name, "Test Repo")
    }
    
    func test_fetchRepos_onFailure() async throws {
        let repository = MockUserDetailRepository()
        repository.response = .failure
        
        let viewModel = UserDetailViewModel(user: GitHubUser(
            id: 1,
            login: "Test User",
            avatar_url: URL(string: "https://www.google.com")!,
            html_url: URL(string: "https://www.google.com")!),
                                            service: repository)
        
        await viewModel.loadRepos()
        
        XCTAssertEqual(viewModel.errorMessage, MockError.failed.localizedDescription)
    }

}
