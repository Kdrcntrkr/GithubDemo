import Foundation

struct GitHubRepo: Codable, Identifiable {
    let id: Int
    let name: String
    let html_url: URL
    let description: String?
}
