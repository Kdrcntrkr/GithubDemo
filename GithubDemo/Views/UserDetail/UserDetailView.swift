import SwiftUI

struct UserDetailView: View {
    @StateObject private var viewModel: UserDetailViewModel

    init(viewModel: UserDetailViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack {
            UserProfileDetailView(user: viewModel.user)
                .padding()

            if viewModel.isLoading {
                ProgressView("Loading...")
                    .padding()
            } else if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding()
            } else {
                List(viewModel.repos) { repo in
                    RepositoryRowView(repo: repo)
                        .padding(.vertical, 4)
                }
                .listStyle(.plain)
            }

            Spacer()
        }
        .onAppear {
            Task {
                await viewModel.loadRepos()
            }
            
        }
    }
}

#Preview {
    let user = GitHubUser(
        id: 1,
        login: "octocat",
        avatar_url: URL(string: "https://avatars.githubusercontent.com/u/1?v=4")!,
        html_url: URL(string: "https://github.com/octocat")!
    )
    return UserDetailView(viewModel: UserDetailViewModel(user: user, service: MockGHManager()))
}
