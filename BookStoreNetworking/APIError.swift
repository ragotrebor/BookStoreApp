//
//  APIError.swift
//  BookStoreApp
//
//  Created by Roberto on 12-05-26.
//


public enum APIError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
}
