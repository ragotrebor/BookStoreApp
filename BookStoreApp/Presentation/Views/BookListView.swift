//
//  BookListView.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//


import SwiftUI

import SwiftUI

struct BookListView: View {

    @StateObject private var viewModel: BookListViewModel
    @EnvironmentObject private var cartManager: CartManager

    init(viewModel: BookListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Books")
                .toolbar {
                    NavigationLink {
                        CartView()
                    } label: {
                        Image(systemName: "cart")
                            .overlay(alignment: .topTrailing) {
                                let count = cartManager.items.values.reduce(0, +)
                                
                                if count > 0 {
                                    Text("\(count)")
                                        .font(.caption2)
                                        .foregroundStyle(.white)
                                        .padding(5)
                                        .background(.red)
                                        .clipShape(Circle())
                                        .offset(x: 8, y: -8)
                                }
                            }
                    }
                    
                }
        }
        .task {
            await viewModel.fetchBooks()
        }
    }
}

private extension BookListView {

    @ViewBuilder
    var content: some View {

        switch viewModel.state {
        case .idle:
            EmptyView()

        case .loading:
            ProgressView()

        case .empty:
            Text("No books available")

        case .error(let message):
            Text(message)

        case .success(let books):
            List(books) { book in
                NavigationLink {
                    BookDetailView(book: book)
                } label: {
                    BookRowView(book: book)
                }
            }
            .listStyle(.plain)
        }
    }
}

#Preview {
    let container = AppContainer()
    return BookListView(
        viewModel: BookListViewModel(
            fetchBooksUseCase: container.fetchBooksUseCase
        )
    )
    .environmentObject(container.cartManager)
    .environmentObject(container.favoritesManager)
}
