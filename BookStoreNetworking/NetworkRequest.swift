//
//  NetworkRequest.swift
//  BookStoreApp
//
//  Created by Roberto on 12-05-26.
//


public protocol NetworkRequest {
    var path: String { get }
    var method: String { get }
    var parameters: [String: Any]? { get }
}