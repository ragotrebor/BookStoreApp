//
//  BookListViewModel.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//

import Foundation
import Combine

@MainActor
final class BookListViewModel: ObservableObject {

    @Published private(set) var state: ViewState<[Book]> = .idle

    private let fetchBooksUseCase: FetchBooksUseCase

    init(fetchBooksUseCase: FetchBooksUseCase) {
        self.fetchBooksUseCase = fetchBooksUseCase
    }

    func fetchBooks() async {
        state = .loading

        do {
            let books = try await fetchBooksUseCase.execute()

            state = books.isEmpty
                ? .empty
                : .success(books)

        } catch {
            state = .error("Failed to load books")
        }
    }
}
