//
//  UserSearchCoordinatorView.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 01.10.25.
//

import SwiftUI

struct UserSearchCoordinatorView: View {
    @ObservedObject var coordinator: UserSearchCoordinator
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            coordinator.build(page: .userSearch)
                .navigationDestination(for: UserSearchPage.self) { page in
                    coordinator.build(page: page)
                }
        }
        .environmentObject(coordinator)
    }
}

#Preview {
    let dependency = MockDependency()
    return UserSearchCoordinatorView(coordinator: UserSearchCoordinator(builder: dependency))
}
