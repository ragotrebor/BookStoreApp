//
//  FetchBooksUseCase.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//


final class FetchBooksUseCase {

    private let repository: BookRepositoryProtocol

    init(repository: BookRepositoryProtocol) {
        self.repository = repository
    }

    func execute() async throws -> [Book] {
        try await repository.fetchBooks()
    }
}
