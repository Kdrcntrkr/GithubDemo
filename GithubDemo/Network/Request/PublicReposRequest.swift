import Foundation

struct PublicReposRequest: Request {
    let username: String

    var baseURL: String { "https://api.github.com" }
    var endpoint: String { "/users/\(username)/repos" }
    var method: String { "GET" }
    var headers: [String : String]? { nil }
    var body: Data? { nil }
}
