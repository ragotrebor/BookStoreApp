//
//  FavoritesManager.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//


import Foundation
import Combine

@MainActor
final class FavoritesManager: ObservableObject {

    @Published private(set) var favoriteIDs: Set<String> = []

    private let key = "favorite_books"

    init() {
        loadFavorites()
    }

    func toggleFavorite(bookID: String) {
        if favoriteIDs.contains(bookID) {
            favoriteIDs.remove(bookID)
        } else {
            favoriteIDs.insert(bookID)
        }
        saveFavorites()
    }

    func isFavorite(bookID: String) -> Bool {
        favoriteIDs.contains(bookID)
    }

    private func saveFavorites() {
        UserDefaults.standard.set(Array(favoriteIDs), forKey: key)
    }

    private func loadFavorites() {
        let saved = UserDefaults.standard.stringArray(forKey: key) ?? []
        favoriteIDs = Set(saved)
    }
}
