//
//  AppContainer.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//


import Foundation
import BookStoreNetworking

@MainActor
final class AppContainer {

    let cartManager: CartManager
    let favoritesManager: FavoritesManager
    let apiClient: NetworkClientProtocol
    let bookRepository: BookRepository
    let fetchBooksUseCase: FetchBooksUseCase

    init() {
        self.cartManager = CartManager()
        self.favoritesManager = FavoritesManager()

        guard let baseURL = URL(string: "https://dfthmq.mockapi.dog") else {
            fatalError("Invalid Base URL")
        }

        let client = APIClient(baseURL: baseURL)
        self.apiClient = client
        
        self.bookRepository = BookRepository(networkClient: client)
        self.fetchBooksUseCase = FetchBooksUseCase(repository: bookRepository)
    }
}
