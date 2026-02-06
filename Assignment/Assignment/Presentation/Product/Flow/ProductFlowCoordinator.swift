//
//  ProductFlowCoordinator.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import UIKit

protocol ProductListFlowCoordinatorProtocol {
    func makeProductListViewController(actions: ProductListViewModelActions) -> ProductListViewController
    func makeProductDetailViewController(product: Product) -> UIViewController
}

final class ProductFlowCoordinator {
    private weak var navigationController: UINavigationController?
    private weak var productListViewController: ProductListViewController?
    
    private let dependencies: ProductListFlowCoordinatorProtocol
    
    init(navigationController: UINavigationController, dependencies: ProductListFlowCoordinatorProtocol) {
        self.navigationController = navigationController
        self.dependencies = dependencies
    }
    
    func start() {
        let actions = ProductListViewModelActions(showProductDetails: showProductDetails)
        let viewController = dependencies.makeProductListViewController(actions: actions)
        navigationController?.pushViewController(viewController, animated: false)
        productListViewController = viewController
    }
    
    private func showProductDetails(product: Product) {
        let viewController = dependencies.makeProductDetailViewController(product: product)
        navigationController?.pushViewController(viewController, animated: true)
    }
}
