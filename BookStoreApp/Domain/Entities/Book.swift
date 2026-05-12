//
//  Book.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//


import Foundation

struct Book: Identifiable, Equatable, Hashable {
    let id: String
    let title: String
    let author: String
    let imageURL: String
    let description: String
    let price: Double
}
