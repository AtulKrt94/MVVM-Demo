//
//  ProductListViewModel.swift
//  Assignment
//
//  Created by Atul Kumar on 05/02/26.
//

import Foundation

protocol ProductListViewModelDelegate: AnyObject {
    func didFetchProducts()
    func didUpdateLoading(_ state: ProductListLoading)
    func didReceiveError(error: ProductListError)
}

enum ProductListLoading {
    case loading
    case completed
}

struct ProductListViewModelActions {
    let showProductDetails: (Product) -> Void
}

final class ProductListViewModel {
    private(set) var products: [Product] = []
    private var currentPage: Int = 0
    private var limit: Int = 10
    private var canLoadMore = true
    private let productsUseCase: ProductUseCase
    private var isFetching = false
    
    private let actions: ProductListViewModelActions
    
    weak var delegate: ProductListViewModelDelegate?
    
    init(actions: ProductListViewModelActions, productsUseCase: ProductUseCase) {
        self.actions = actions
        self.productsUseCase = productsUseCase
    }
    
    func fetchProducts() async {
        guard !isFetching && canLoadMore else { return }
        delegate?.didUpdateLoading(.loading)
        do {
            Log.api("Fetching for page: \(currentPage) Limit: \(limit)")
    
            let productList = try await productsUseCase.fetchProducts(page: currentPage,
                                                                   limit: limit,
                                                                   category: "electronics")
            Log.api("Received: \(productList.products.count) products")
            limit = productList.pagination.limit
            if !productList.products.isEmpty {
                currentPage = currentPage + 1
                canLoadMore = products.count < productList.pagination.total
            } else {
                canLoadMore = false
            }
            products.append(contentsOf: productList.products)
            
            Log.api("Can Load more: \(canLoadMore) Product count: \(products.count) Total: \(productList.pagination.total)")
            if products.isEmpty {
                delegate?.didReceiveError(error: .emptyList)
            } else {
                delegate?.didFetchProducts()
            }
        } catch let error as ProductListError {
            delegate?.didReceiveError(error: error)
        } catch {
            delegate?.didReceiveError(error: .requestFailed)
        }
        delegate?.didUpdateLoading(.completed)
    }
}

extension ProductListViewModel {
    func showProductDetails(index: Int) {
        actions.showProductDetails(products[index])
    }
}
