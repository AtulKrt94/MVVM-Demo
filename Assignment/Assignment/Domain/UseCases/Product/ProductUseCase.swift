//
//  ProductUseCase.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

protocol ProductUseCase {
    func fetchProducts(page: Int, limit: Int, category: String) async throws -> ProductList
}
