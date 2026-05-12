//
//  APIClient.swift
//  BookStoreApp
//
//  Created by Roberto on 12-05-26.
//

import Foundation

public final class APIClient: NetworkClientProtocol {
    private let baseURL: URL
    private let session: URLSession

    public init(baseURL: URL, session: URLSession = .shared) {
        self.baseURL = baseURL
        self.session = session
    }

    public func request<T: Decodable>(_ request: NetworkRequest) async throws -> T {
        let url = baseURL.appendingPathComponent(request.path)
                
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method
        
        let (data, response) = try await session.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            throw APIError.invalidResponse
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw APIError.decodingError
        }
    }
}
