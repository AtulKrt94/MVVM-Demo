//
//  ErrorModel.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

enum ProductListError: Error {
    case noInternet             // Connection lost
    case serverMaintenance      // 5xx errors
    case sessionExpired         // 401 Unauthorized
    case accessDenied           // 403 Forbidden
    case requestFailed          // 400s or generic issues
    case emptyList              // Success but no data returned
    
    var message: String {
        switch self {
        case .noInternet:
            return "Check your internet connection and try again."
        case .serverMaintenance:
            return "Our servers are currently undergoing maintenance. Please try later."
        case .sessionExpired:
            return "Your session has expired. Please log in again."
        case .accessDenied:
            return "You don't have permission to view these products."
        case .emptyList:
            return "No products found in this category."
        case .requestFailed:
            return "Something went wrong. Please try again."
        }
    }
}

