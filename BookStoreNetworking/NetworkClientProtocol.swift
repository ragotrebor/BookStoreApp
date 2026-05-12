//
//  NetworkClientProtocol.swift
//  BookStoreApp
//
//  Created by Roberto on 12-05-26.
//


public protocol NetworkClientProtocol {
    func request<T: Decodable>(_ request: NetworkRequest) async throws -> T
}