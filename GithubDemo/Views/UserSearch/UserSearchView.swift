//
//  UserSearchView.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 30.09.25.
//

import SwiftUI

struct UserSearchView: View {
    @EnvironmentObject private var coordinator: UserSearchCoordinator

    @StateObject private var viewModel: UserSearchViewModel

    init(viewModel: UserSearchViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack {
            CustomSearchBarView(text: $viewModel.searchText, onSearch: {
                Task {
                    await viewModel.search()
                }
            })

            if viewModel.isLoading {
                ProgressView("Searching...")
                    .padding()
            } else if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding()
            } else {
                List(viewModel.users) { user in
                    Button {
                        coordinator.navigate(page: .detail(user))
                    } label: {
                        UserRowView(user: user)
                    }
                }
                .listStyle(.plain)
            }
            Spacer()
        }
        .navigationTitle("Search Users")
    }
}

#Preview {
    UserSearchView(viewModel: UserSearchViewModel(service: MockGHManager()))
}
