//
//  ProductListViewController.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import UIKit

final class ProductListViewController: UIViewController {
    
    @IBOutlet weak var productListTableView: UITableView!
    @IBOutlet weak var loadingView: UIView!
    @IBOutlet weak var loadingIndicator: UIActivityIndicatorView!
    
    private let viewModel: ProductListViewModel
    private weak var activeErrorView: ErrorView?
    
    init(viewModel: ProductListViewModel) {
        self.viewModel = viewModel
        super.init(nibName: "ProductListViewController", bundle: .main)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Product List"
        registerCell()
        productListTableView.dataSource = self
        productListTableView.prefetchDataSource = self
        productListTableView.delegate = self
        
        productListTableView.estimatedRowHeight = 200
        productListTableView.rowHeight = UITableView.automaticDimension
        
        loadingView.isHidden = true
        loadingIndicator.hidesWhenStopped = true
        
        viewModel.delegate = self
        
        fetchProductList()
    }
    
    private func fetchProductList() {
        Task {
            await viewModel.fetchProducts()
        }
    }
    
    private func registerCell() {
        productListTableView.register(UINib(nibName: String(describing: ProductListTableViewCell.self), bundle: .main), forCellReuseIdentifier: ProductListTableViewCell.reuseIdentiFier)
    }
    
    private func showLoading() {
        loadingView.isHidden = false
        loadingIndicator.isHidden = false
        loadingIndicator.startAnimating()
    }
    
    private func stopLoading() {
        loadingView.isHidden = true
        loadingIndicator.stopAnimating()
    }
    
    private func showError(image: UIImage?, message: String, canRetry: Bool) {
        if let existingView = activeErrorView {
            existingView.configure(image: image, message: message, showRetry: canRetry)
            return
        }
        
        let errorView = ErrorView()
        errorView.translatesAutoresizingMaskIntoConstraints = false
        errorView.configure(image: image, message: message, showRetry: canRetry)
        view.addSubview(errorView)
        
        NSLayoutConstraint.activate([
            errorView.topAnchor.constraint(equalTo: view.topAnchor),
            errorView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            errorView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            errorView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        errorView.onRetry = { [weak self] in
            self?.fetchProductList()
            self?.hideErrorView()
        }
        
        self.activeErrorView = errorView
    }
    
    private func hideErrorView() {
        activeErrorView?.removeFromSuperview()
        activeErrorView = nil
    }
}

extension ProductListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: ProductListTableViewCell.reuseIdentiFier) as? ProductListTableViewCell else {
            return UITableViewCell()
        }
        cell.populate(with: viewModel.products[indexPath.row])
        return cell
    }
}

extension ProductListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        viewModel.showProductDetails(index: indexPath.row)
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let threshold = viewModel.products.count - 1
        if indexPath.row >= threshold && indexPath.row > 0 {
            Task {
                await viewModel.fetchProducts()
            }
        }
    }
}

extension ProductListViewController: UITableViewDataSourcePrefetching {
    func tableView(_ tableView: UITableView, prefetchRowsAt indexPaths: [IndexPath]) {
        for indexPath in indexPaths {
            guard indexPath.row < viewModel.products.count else {
                continue
            }
            
            let product = viewModel.products[indexPath.row]
            guard let url = URL(string: product.image) else {
                continue
            }
            
            Task {
                try? await ImageDownloader.shared.image(from: url)
            }
        }
    }
    
    func tableView(_ tableView: UITableView, cancelPrefetchingForRowsAt indexPaths: [IndexPath]) {
        for indexPath in indexPaths {
            guard indexPath.row < viewModel.products.count else { continue }
            
            let product = viewModel.products[indexPath.row]
            if let url = URL(string: product.image) {
                Task {
                    await ImageDownloader.shared.cancelDownload(for: url)
                }
            }
        }
    }
}

extension ProductListViewController: ProductListViewModelDelegate {
    func didFetchProducts() {
        productListTableView.reloadData()
    }
    
    func didUpdateLoading(_ state: ProductListLoading) {
        switch state {
        case .loading:
            showLoading()
        case .completed:
            stopLoading()
        }
    }
    
    func didReceiveError(error: ProductListError) {
        switch error {
        case .noInternet:
            showError(image: UIImage(systemName: "wifi.slash"),
                      message: error.message,
                      canRetry: true)
            
        case .serverMaintenance, .sessionExpired, .accessDenied, .requestFailed:
            showError(image: UIImage(systemName: "exclamationmark.triangle"),
                      message: error.message,
                      canRetry: true)
            
        case .emptyList:
            showError(image: UIImage(systemName: "tray"),
                      message: "No products found",
                      canRetry: false)
        }
    }
}
