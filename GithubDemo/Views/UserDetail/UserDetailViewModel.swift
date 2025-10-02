//
//  UserDetailViewModel.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 01.10.25.
//

import Foundation
import Combine

@MainActor
class UserDetailViewModel: ObservableObject {
    let user: GitHubUser

    @Published var repos: [GitHubRepo] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let service: UserReposServiceProtocol

    init(user: GitHubUser, service: UserReposServiceProtocol) {
        self.user = user
        self.service = service
    }

    func loadRepos() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let fetched = try await service.fetchPublicRepos(for: user.login)
            self.repos = fetched
            self.isLoading = false
        } catch {
            self.errorMessage = error.localizedDescription
            self.isLoading = false
        }
    }
}
