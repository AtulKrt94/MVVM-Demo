//
//  ProductDTOMapper.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

extension ProductListDTO {
    func toDomain() -> ProductList {
        return ProductList(products: products.map({ $0.toDomain() }),
                           pagination: pagination.toDomain())
    }
}

extension RatingDTO {
    func toDomain() -> Rating {
        return Rating(rate: rate, count: count)
    }
}

extension ProductDTO {
    func toDomain() -> Product {
        let domainSpecs = specs.map { (key, value) in
            Specifications(key: key.capitalized, value: value.displayValue)
        }
        return Product(id: id,
                       title: title,
                       price: price,
                       description: description,
                       category: category.toDomain(),
                       brand: brand,
                       stock: stock,
                       image: image,
                       specs: domainSpecs,
                       rating: rating.toDomain())
    }
}

extension CategoryDTO {
    func toDomain() -> Category {
        switch self {
        case .electronics:
            return .electronics
        }
    }
}

extension PaginationDTO {
    func toDomain() -> Pagination {
        return Pagination(page: page, limit: limit, total: total)
    }
}

