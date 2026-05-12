//
//  BookDetailView.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//


import SwiftUI

struct BookDetailView: View {

    let book: Book

    @EnvironmentObject private var cartManager: CartManager
    @EnvironmentObject private var favoritesManager: FavoritesManager

    var body: some View {

        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                AsyncImage(url: URL(string: book.imageURL)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(maxWidth: .infinity)
                .frame(height: 300)

                VStack(alignment: .leading, spacing: 12) {
                    Text(book.title)
                        .font(.title)
                        .bold()

                    Text(book.author)
                        .font(.headline)
                        .foregroundStyle(.secondary)

                    Text("$\(book.price, specifier: "%.2f")")
                        .font(.title3)
                        .bold()

                    Text(book.description)
                        .font(.body)
                }

                Group {
                    let quantity = cartManager.quantity(for: book)
                    if quantity == 0 {

                        Button {
                            cartManager.add(book)
                        } label: {
                            Text("Add to Cart")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)

                    } else {

                        HStack(spacing: 24) {

                            Button {
                                cartManager.remove(book)
                            } label: {
                                Image(systemName: "minus.circle.fill")
                                    .font(.title2)
                            }

                            Text("\(quantity)")
                                .font(.title3)
                                .bold()
                                .frame(minWidth: 30)

                            Button {
                                cartManager.add(book)
                            } label: {
                                Image(systemName: "plus.circle.fill")
                                    .font(.title2)
                            }
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .padding(.top, 8)

            }
            .padding()
        }
        .toolbar {
            Button {
                favoritesManager.toggleFavorite(bookID: book.id)
            } label: {
                Image(
                    systemName: favoritesManager.isFavorite(bookID: book.id)
                    ? "heart.fill"
                    : "heart"
                )
            }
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
}

#Preview {
    BookDetailView(
        book: Book(
            id: "1",
            title: "Sample",
            author: "Author",
            imageURL: "",
            description: "Description",
            price: 20
        )
    )
}
