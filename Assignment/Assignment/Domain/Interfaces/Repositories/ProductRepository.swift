//
//  ProductRepository.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

protocol ProductRepository {
    func getproducts(page: Int, limit: Int, category: String) async throws -> ProductList
}
