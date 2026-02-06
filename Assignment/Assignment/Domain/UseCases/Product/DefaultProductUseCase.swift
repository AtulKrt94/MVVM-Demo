//
//  DefaultProductUseCase.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

final class DefaultProductUseCase: ProductUseCase {
    
    private let productRepository: ProductRepository
    
    init(productRepository: ProductRepository) {
        self.productRepository = productRepository
    }
    
    func fetchProducts(page: Int, limit: Int, category: String) async throws -> ProductList {
        try await productRepository.getproducts(page: page, limit: limit, category: category)
    }
}
