//
//  SearchUserCoordinator.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 01.10.25.
//

import SwiftUI
import Combine

enum UserSearchPage: Hashable {
    case userSearch
    case detail(GitHubUser)
}

@MainActor
class UserSearchCoordinator: ObservableObject {
    @Published var path: NavigationPath = NavigationPath()
    var builder: any SearchBuilder
    
    init(builder: any SearchBuilder) {
        self.builder = builder
    }
    
    func navigate(page: UserSearchPage) {
        path.append(page)
    }
    
    func pop() {
        if path.isEmpty { return }
        path.removeLast()
    }
    
    @ViewBuilder
    func build(page: UserSearchPage) -> some View {
        switch page {
        case .userSearch:
            builder.buildUserSearchView()
        case .detail(let user):
            builder.buildUserDetailView(user: user)
        }
    }
}

protocol SearchBuilder {
    func buildUserSearchView() -> AnyView
    func buildUserDetailView(user: GitHubUser) -> AnyView
}


