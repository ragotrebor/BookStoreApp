//
//  BookMapper.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//

import Foundation
import BookStoreNetworking

extension BookDTO {

    func toDomain() -> Book {
        Book(
            id: id,
            title: title,
            author: author,
            imageURL: imageURL,
            description: description,
            price: price
        )
    }
}
