//
//  AppFlowCoordinator.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import UIKit

final class AppFlowCoordinator {
    
    var navigationController: UINavigationController
    private let container: DIContainer
    
    init(
        navigationController: UINavigationController,
        container: DIContainer
    ) {
        self.navigationController = navigationController
        self.container = container
    }
    
    func start() {
        let productListDIContainer = container.makeProductListDIContainer()
        let flowCoordinator = productListDIContainer.makeProductFlowCoordinator(navigationController: navigationController)
        
        flowCoordinator.start()
    }
}
