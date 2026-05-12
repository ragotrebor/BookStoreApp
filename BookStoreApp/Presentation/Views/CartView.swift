//
//  CartView.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//


import SwiftUI

struct CartView: View {

    @EnvironmentObject private var cartManager: CartManager

    var body: some View {
        VStack {
            if cartManager.items.isEmpty {

                ContentUnavailableView(
                    "Empty Cart",
                    systemImage: "cart"
                )

            } else {
                List(cartManager.cartBooks) { book in

                    let quantity = cartManager.quantity(for: book)

                    HStack(spacing: 16) {

                        AsyncImage(url: URL(string: book.imageURL)) { image in
                            image
                                .resizable()
                                .scaledToFill()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 50, height: 70)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                        VStack(alignment: .leading, spacing: 4) {

                            Text(book.title)
                                .font(.headline)

                            Text(book.author)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            Text("$\(book.price, specifier: "%.2f")")
                                .bold()
                        }

                        Spacer()

                        VStack(spacing: 12) {

                            Button {
                                cartManager.removeAll(book)
                            } label: {
                                Image(systemName: "trash")
                                    .foregroundStyle(.red)
                            }
                            .buttonStyle(.plain)

                            HStack {

                                Button {
                                    cartManager.remove(book)
                                } label: {
                                    Image(systemName: "minus.circle.fill")
                                }
                                .buttonStyle(.plain)

                                Text("\(quantity)")
                                    .frame(minWidth: 24)

                                Button {
                                    cartManager.add(book)
                                } label: {
                                    Image(systemName: "plus.circle.fill")
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding(.vertical, 4)
                }
                HStack {

                    Text("Total")
                        .font(.title3)
                        .bold()

                    Spacer()

                    Text("$\(cartManager.total, specifier: "%.2f")")
                        .font(.title3)
                        .bold()
                }
                .padding()
            }
        }
        .navigationTitle("Cart")
    }
}
