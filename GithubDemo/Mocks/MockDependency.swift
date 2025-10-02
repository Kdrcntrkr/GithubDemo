//
//  MockDependency.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 02.10.25.
//
import SwiftUI

class MockDependency: Dependencies {
    lazy var ghManager: GHManagerProtocol = {
        return MockGHManager()
    }()
}

extension MockDependency: SearchBuilder {
    func buildUserSearchView() -> AnyView {
        let vm = UserSearchViewModel(service: ghManager)
        return AnyView(UserSearchView(viewModel: vm))
    }
    
    func buildUserDetailView(user: GitHubUser) -> AnyView {
        let vm = UserDetailViewModel(user: user, service: ghManager)
        return AnyView(UserDetailView(viewModel: vm))
    }
}
