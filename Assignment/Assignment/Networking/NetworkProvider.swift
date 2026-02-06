//
//  NetworkProvider.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation


enum NetworkError: Error {
    case error(statusCode: Int, data: Data?)
    case notConnected
    case generic(Error)
    case invalidURL
}

protocol NetworkProviderProtocol {
    func request<T: Decodable>(_ target: APIEndpoint) async throws -> T
}

final class NetworkProvider: NetworkProviderProtocol {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func request<T: Decodable>(_ target: APIEndpoint) async throws -> T {
        let data: Data
        let response: URLResponse
        
        do {
            (data, response) = try await session.data(for: target.urlRequest)
        } catch {
            let urlError = error as? URLError
            if urlError?.code == .notConnectedToInternet {
                throw NetworkError.notConnected
            }
            throw NetworkError.generic(error)
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.generic(URLError(.badServerResponse))
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.error(statusCode: httpResponse.statusCode, data: data)
        }
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.generic(error)
        }
    }
}
