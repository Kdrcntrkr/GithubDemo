//
//  Dependency.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 01.10.25.
//
import SwiftUI
protocol Dependencies { }

class Dependency: Dependencies {
    lazy var ghManager: GHManagerProtocol = {
        return GHManager()
    }()
}

extension Dependency: SearchBuilder {
    func buildUserSearchView() -> AnyView {
        let vm = UserSearchViewModel(service: ghManager)
        return AnyView(UserSearchView(viewModel: vm))
    }

    func buildUserDetailView(user: GitHubUser) -> AnyView {
        let vm = UserDetailViewModel(user: user, service: ghManager)
        return AnyView(UserDetailView(viewModel: vm))
    }
}
