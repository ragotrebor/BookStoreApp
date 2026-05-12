//
//  BookRowView.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//


import SwiftUI

struct BookRowView: View {

    let book: Book

    @EnvironmentObject private var favoritesManager: FavoritesManager

    var body: some View {

        HStack(spacing: 16) {

            AsyncImage(url: URL(string: book.imageURL)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 70, height: 100)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 8) {

                HStack {

                    Text(book.title)
                        .font(.headline)

                    Spacer()

                    if favoritesManager.isFavorite(bookID: book.id) {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(.red)
                    }
                }

                Text(book.author)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text("$\(book.price, specifier: "%.2f")")
                    .font(.subheadline)
                    .bold()
            }

            Spacer()
        }
        .padding(.vertical, 8)
    }
}
