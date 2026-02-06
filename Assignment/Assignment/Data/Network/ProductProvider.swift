//
//  ProductProvider.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

protocol ProductProviderProtocol {
    func fetchProducts(page: Int, limit: Int, category: String) async throws -> ProductListDTO
}

final class ProductProvider: ProductProviderProtocol {
    let provider: NetworkProviderProtocol
    
    init(provider: NetworkProviderProtocol = NetworkProvider()) {
        self.provider = provider
    }
    
    func fetchProducts(page: Int, limit: Int, category: String) async throws -> ProductListDTO {
        try await provider.request(ProductTarget.getProducts(page: page, limit: limit, category: category))
    }
}
