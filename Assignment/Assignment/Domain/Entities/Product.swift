//
//  Product.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

struct ProductList: Equatable, Identifiable {
    let id = UUID()
    let products: [Product]
    let pagination: Pagination
}

struct Product: Equatable, Identifiable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: Category
    let brand: String
    let stock: Int
    let image: String
    let specs: [Specifications]
    let rating: Rating
}

enum Category: String, Equatable, Identifiable {
    case electronics
    var id: Self { self }
}

 struct Specifications: Equatable, Identifiable {
     let id = UUID()
     let key: String
     let value: String
 }

struct Rating: Equatable, Identifiable {
    let id = UUID()
    let rate: Float
    let count: Int
}

struct Pagination: Equatable, Identifiable {
    var id: Int { page }
    let page: Int
    let limit: Int
    let total: Int
}
