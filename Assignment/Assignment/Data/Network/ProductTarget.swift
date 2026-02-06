//
//  ProductTarget.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

// https://fakeapi.net/products?page=0&limit=10&category=electronics

enum ProductTarget {
    case getProducts(page: Int, limit: Int, category: String)
    
}

extension ProductTarget: APIEndpoint {
    var body: Data? {
        switch self {
        case .getProducts:
            return nil
        }
    }
    
    var baseURL: URL { URL(string: "https://fakeapi.net")! }
    var path: String {
        switch self {
        case .getProducts:
            return "/products"
        }
    }
    var method: HTTPMethod {
        switch self {
        case .getProducts:
            return .get
        }
    }
    var headers: [String: String]? { nil }
    
    var queryItems: [URLQueryItem]? {
        switch self {
        case .getProducts(let page, let limit, let category):
            return [
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "limit", value: "\(limit)"),
                URLQueryItem(name: "category", value: category)
            ]
        }
    }
}
