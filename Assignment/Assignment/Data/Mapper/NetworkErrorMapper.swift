//
//  NetworkErrorMapper.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

extension NetworkError: Mappable {
    func toDomain() -> ProductListError {
        switch self {
        case .notConnected:
            return .noInternet
            
        case .error(let statusCode, _):
            switch statusCode {
            case 401: return .sessionExpired
            case 403: return .accessDenied
            case 404: return .requestFailed
            case 500...599: return .serverMaintenance
            default: return .requestFailed
            }
            
        case .generic, .invalidURL:
            return .requestFailed
        }
    }
}
