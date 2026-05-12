//
//  BooksResponseDTO.swift
//  BookStoreApp
//
//  Created by Roberto on 12-05-26.
//


struct BooksResponseDTO: Decodable {
    let books: [BookDTO]
}