import Foundation

protocol SearchUsersServiceProtocol {
    func fetchUsers(searchText: String) async throws -> [GitHubUser]
}

protocol UserReposServiceProtocol {
    func fetchPublicRepos(for username: String) async throws -> [GitHubRepo]
}

protocol GHManagerProtocol: SearchUsersServiceProtocol, UserReposServiceProtocol { }

final class GHManager: GHManagerProtocol {
    private let networkClient: NetworkClientProtocol
    
    init(networkClient: NetworkClientProtocol = NetworkClient()) {
        self.networkClient = networkClient
    }
    
    func fetchUsers(searchText: String) async throws -> [GitHubUser] {
        let response: SearchUsersResponse = try await networkClient.sendRequest(request: SearchUsersRequest(query: searchText))
        return response.items
    }
    
    func fetchPublicRepos(for username: String) async throws -> [GitHubRepo] {
        try await networkClient.sendRequest(request: PublicReposRequest(username: username))
    }
}
