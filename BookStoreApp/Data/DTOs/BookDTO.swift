//
//  BookDTO.swift
//  BookStoreApp
//
//  Created by Roberto on 12-05-26.
//


struct BookDTO: Decodable {
    let id: String
    let title: String
    let author: String
    let description: String
    let imageURL: String
    let price: Double
}