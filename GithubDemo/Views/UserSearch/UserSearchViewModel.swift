//
//  UserSearchViewModel.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 01.10.25.
//

import Foundation
import Combine

@MainActor
class UserSearchViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var isLoading: Bool = false
    @Published var users: [GitHubUser] = []
    @Published var errorMessage: String?

    private let service: SearchUsersServiceProtocol

    init(service: SearchUsersServiceProtocol) {
        self.service = service
    }

    func search() async {
        guard !searchText.isEmpty else { return }
        isLoading = true
        errorMessage = nil
        users = []
        
        do {
            let fetched = try await service.fetchUsers(searchText: searchText)
            self.users = fetched
            self.isLoading = false
        } catch {
            self.errorMessage = error.localizedDescription
            self.isLoading = false
        }
    }
}
