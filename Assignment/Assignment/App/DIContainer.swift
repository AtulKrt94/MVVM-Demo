//
//  DIContainer.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

final class DIContainer {
    
    private let networkProvider: NetworkProviderProtocol
    
    init(networkProvider: NetworkProviderProtocol = NetworkProvider()) {
        self.networkProvider = networkProvider
    }
    
    func makeProductListDIContainer() -> ProductListDIContainer {
        ProductListDIContainer(networkProvider: networkProvider)
    }
}
