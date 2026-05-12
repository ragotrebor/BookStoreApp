//
//  BookRepository.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//


import Foundation
import BookStoreNetworking

final class BookRepository: BookRepositoryProtocol {
    private let networkClient: NetworkClientProtocol
    
    init(networkClient: NetworkClientProtocol) {
        self.networkClient = networkClient
    }
    
    func fetchBooks() async throws -> [Book] {
        let response: BooksResponseDTO = try await networkClient.request(BookEndpoint.fetchBooks)
        return response.books.map { $0.toDomain() }
    }
}
