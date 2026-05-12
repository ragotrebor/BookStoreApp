//
//  CartManager.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//

import Foundation
import Combine

@MainActor
final class CartManager: ObservableObject {

    @Published private(set) var items: [String: Int] = [:]
    @Published private(set) var books: [String: Book] = [:]

    var total: Double {
        items.reduce(0) { result, item in
            guard let book = books[item.key] else { return result }
            return result + (book.price * Double(item.value))
        }
    }

    func quantity(for book: Book) -> Int {
        items[book.id] ?? 0
    }

    func add(_ book: Book) {
        books[book.id] = book
        items[book.id, default: 0] += 1
    }

    func remove(_ book: Book) {

        guard let quantity = items[book.id] else { return }

        if quantity <= 1 {
            items.removeValue(forKey: book.id)
            books.removeValue(forKey: book.id)
        } else {
            items[book.id] = quantity - 1
        }
    }

    func removeAll(_ book: Book) {
        items.removeValue(forKey: book.id)
        books.removeValue(forKey: book.id)
    }

    var cartBooks: [Book] {
        books.values.sorted { $0.title < $1.title }
    }
}
