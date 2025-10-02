//
//  NetworkClient.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 30.09.25.
//

import Foundation

// This protocol helps to inject mock data for testing purposes instead of URLSession
protocol URLSessionProtocol {
    func data(from url: URL) async throws -> (Data, URLResponse)
}

extension URLSession: URLSessionProtocol { }

protocol NetworkClientProtocol {
    func sendRequest<T: Decodable>(request: Request) async throws -> T
}

final class NetworkClient: NetworkClientProtocol {
    private var urlSession: URLSessionProtocol
    
    init(urlSession: URLSessionProtocol = URLSession.shared) {
        self.urlSession = urlSession
    }
    
    func sendRequest<T: Decodable>(request: Request) async throws -> T {
        guard let requestUrl = URL(string: request.baseURL + request.endpoint) else {
            throw RepositoryError.badURL
        }
        
        // These code can be used for passing Github's request limitation by using token
        /*
        var request = URLRequest(url: requestUrl)
        request.httpMethod = "GET"
        request.setValue("token <your token>", forHTTPHeaderField: "Authorization")
        let (data, response) = try await  URLSession.shared.data(for: request)
        */
        
       let (data, response) = try await urlSession.data(from: requestUrl) // comment this line if token is used, will break unit testing for this class
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RepositoryError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw RepositoryError.statusCode(httpResponse.statusCode)
        }
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw RepositoryError.decodingError(error.localizedDescription)
        }
        
    }
}

enum RepositoryError: Error {
    case badURL
    case invalidResponse
    case statusCode(Int)
    case decodingError(String)
}
