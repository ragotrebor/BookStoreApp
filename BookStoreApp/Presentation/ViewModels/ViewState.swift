//
//  ViewState.swift
//  BookStoreApp
//
//  Created by Roberto on 11-05-26.
//


enum ViewState<T> {
    case idle
    case loading
    case success(T)
    case empty
    case error(String)
}