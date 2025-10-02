//
//  NetworkClientTests.swift
//  GithubDemo
//
//  Created by Kadircan Türker on 01.10.25.
//

import XCTest
@testable import GithubDemo

@MainActor
final class NetworkClientTests: XCTestCase {
    class MockURLSession: URLSessionProtocol {
        let usersData = """
        [
          {
            "id": 1,
            "login": "testuser",
            "avatar_url": "https://www.google.com",
            "html_url": "https://www.google.com"
          }
        ]
        """.data(using: .utf8)!
        
        var response = HTTPURLResponse(
            url: URL(string: "http://www.test.com")!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )!
        
        func data(from url: URL) async throws -> (Data, URLResponse) {
            return (usersData, response)
        }
    }
    
    func test_fetchUsers_success() async throws {
        let mockURLSession = MockURLSession()
        let sut = NetworkClient(urlSession: mockURLSession)
        
        let users: [GitHubUser] = try await sut.sendRequest(request: SearchUsersRequest(query: "Test"))
        XCTAssertEqual(users.count, 1)
        XCTAssertEqual(users.first?.login, "testuser")
    }
    
    func test_sendRequest_Failure() async throws {
        let session = MockURLSession()
        session.response = HTTPURLResponse(
            url: URL(string: "htttp://www.test.com")!,
            statusCode: 404,
            httpVersion: nil,
            headerFields: nil
        )!
        
        let sut = NetworkClient(urlSession: session)
        
        do {
            let _: [GitHubUser] = try await sut.sendRequest(request: SearchUsersRequest(query: "Test"))
            XCTFail("Expected to throw error but succeeded.")
        } catch let error as RepositoryError {
            switch error {
            case .statusCode(let statusCode):
                XCTAssertEqual(404, statusCode)
            default:
                XCTFail("Failed to get correct error")
            }
        } catch {
            XCTFail("Failed to get correct error")
        }
        
    }
}
