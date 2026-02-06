//
//  ProductListDTO.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

struct ProductListDTO: Decodable, Mappable {
    let products: [ProductDTO]
    let pagination: PaginationDTO
    
    private enum CodingKeys: String, CodingKey {
        case products = "data"
        case pagination
    }
}

struct ProductDTO: Decodable, Mappable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: CategoryDTO
    let brand: String
    let stock: Int
    let image: String
    let specs: [String: SpecificationsDTO]
    let rating: RatingDTO
}

enum CategoryDTO: String, Decodable, Mappable {
    case electronics
}

struct RatingDTO: Decodable, Mappable {
    let rate: Float
    let count: Int
}

struct PaginationDTO: Decodable, Mappable {
    let page: Int
    let limit: Int
    let total: Int
}

enum SpecificationsDTO: Decodable {
    case string(String)
    case bool(Bool)
    case int(Int)
    case double(Double)
    
    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(String.self) {
            self = .string(value)
        } else if let value = try? container.decode(Bool.self) {
            self = .bool(value)
        } else if let value = try? container.decode(Int.self) {
            self = .int(value)
        } else if let value = try? container.decode(Double.self) {
            self = .double(value)
        } else {
            throw DecodingError.typeMismatch(SpecificationsDTO.self,
                                             .init(codingPath: decoder.codingPath,
                                                   debugDescription: "Unsupported type"))
        }
    }
    
    var displayValue: String {
        switch self {
        case .string(let v): return v
        case .bool(let v): return v ? "Yes" : "No"
        case .int(let v): return "\(v)"
        case .double(let v): return "\(v)"
        }
    }
}
