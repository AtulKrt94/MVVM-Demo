//
//  ProductListDIContainer.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import UIKit

final class ProductListDIContainer: ProductListFlowCoordinatorProtocol {
    
    private let networkProvider: NetworkProviderProtocol
    
    init(networkProvider: NetworkProviderProtocol) {
        self.networkProvider = networkProvider
    }
    
    func makeProductListUseCase() -> ProductUseCase {
        DefaultProductUseCase(productRepository: makeProductListRepository())
    }
    
    func makeProductListRepository() -> ProductRepository {
        return DefaultProductRepository(provider: makeProductProvider())
    }
    
    func makeProductProvider() -> ProductProviderProtocol {
        return ProductProvider(provider: networkProvider)
    }
    
    func makeProductFlowCoordinator(navigationController: UINavigationController) -> ProductFlowCoordinator {
        ProductFlowCoordinator(navigationController: navigationController,
                               dependencies: self)
    }
    
    func makeProductListViewController(actions: ProductListViewModelActions) -> ProductListViewController {
        let viewModel = ProductListViewModel(actions: actions, productsUseCase: makeProductListUseCase())
        let viewController = ProductListViewController(viewModel: viewModel)
        return viewController
    }
    
    func makeProductDetailViewController(product: Product) -> UIViewController {
        let viewController = ProductDetailViewController(product: product)
        return viewController
    }
}
