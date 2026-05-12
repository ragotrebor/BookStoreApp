//
//  BookRepositoryProtocol.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//


protocol BookRepositoryProtocol {
    func fetchBooks() async throws -> [Book]
}