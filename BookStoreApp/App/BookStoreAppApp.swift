//
//  BookStoreAppApp.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//

import SwiftUI

@main
struct BookStoreAppApp: App {
    
    private let container = AppContainer()
    
    var body: some Scene {
        WindowGroup {
            BookListView(
                viewModel: BookListViewModel(
                    fetchBooksUseCase: container.fetchBooksUseCase
                )
            )
            .environmentObject(container.cartManager)
            .environmentObject(container.favoritesManager)
        }
    }
}
