//
//  CartManagerTests.swift
//  BookStoreApp
//
//  Created by Roberto on 12-05-26.
//


@testable import BookStoreApp
import XCTest

@MainActor
final class CartManagerTests: XCTestCase {

    private var sut: CartManager!

    override func setUp() {
        super.setUp()
        sut = CartManager()
    }

    override func tearDown() {
        sut = nil
        super.tearDown()
    }

    func test_addBook_increasesQuantity() {

        let book = Book(
            id: "1",
            title: "Dune",
            author: "Frank Herbert",
            imageURL: "",
            description: "",
            price: 20
        )

        sut.add(book)

        XCTAssertEqual(sut.quantity(for: book), 1)
    }

    func test_total_isCalculatedCorrectly() {

        let dune = Book(
            id: "1",
            title: "Dune",
            author: "Frank Herbert",
            imageURL: "",
            description: "",
            price: 20
        )

        let foundation = Book(
            id: "2",
            title: "Foundation",
            author: "Isaac Asimov",
            imageURL: "",
            description: "",
            price: 30
        )

        sut.add(dune)
        sut.add(dune)
        sut.add(foundation)

        XCTAssertEqual(sut.total, 70)
    }
}