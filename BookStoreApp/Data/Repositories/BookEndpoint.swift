//
//  BookEndpoint.swift
//  BookStoreApp
//
//  Created by Roberto on 12-05-26.
//

import BookStoreNetworking

enum BookEndpoint: NetworkRequest {
    case fetchBooks
    
    var path: String {
        switch self {
        case .fetchBooks: return "books"
        }
    }
    
    var method: String { return "GET" }
    var parameters: [String : Any]? { return nil }
}
