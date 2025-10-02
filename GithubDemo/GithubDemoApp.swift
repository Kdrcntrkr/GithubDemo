//
//  GithubDemoApp.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 30.09.25.
//

import SwiftUI

@main
struct GithubDemoApp: App {
    @StateObject private var coordinator: UserSearchCoordinator
    private let dependency: Dependency

    init() {
        let dependency = Dependency()
        self.dependency = dependency
        _coordinator = StateObject(wrappedValue: UserSearchCoordinator(builder: dependency))
    }

    var body: some Scene {
        WindowGroup {
            UserSearchCoordinatorView(coordinator: coordinator)
        }
    }
}
