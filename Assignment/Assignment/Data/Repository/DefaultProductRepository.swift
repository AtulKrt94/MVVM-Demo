//
//  DefaultProductRepository.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

final class DefaultProductRepository: ProductRepository {
    
    private let provider: ProductProviderProtocol
    
    init(provider: ProductProviderProtocol) {
        self.provider = provider
    }
    
    func getproducts(page: Int, limit: Int, category: String) async throws -> ProductList {
        do {
            let prods = try await provider.fetchProducts(page: page, limit: limit, category: category)
            return prods.toDomain()
        } catch let error as NetworkError {
            throw error.toDomain()
        } catch {
            throw ProductListError.requestFailed
        }
    }
}
