//
//  ProductDetailViewController.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import UIKit

final class ProductDetailViewController: UIViewController {
    
    @IBOutlet private weak var productImageView: AppImageView!
    @IBOutlet private weak var productStackView: UIStackView!
    @IBOutlet private weak var productTitle: UILabel!
    @IBOutlet private weak var productDescription: UILabel!
    @IBOutlet private weak var productCategory: UILabel!
    @IBOutlet private weak var productPrice: UILabel!
    
    private let product: Product
    
    init(product: Product) {
        self.product = product
        super.init(nibName: "ProductDetailViewController", bundle: .main)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Product detail"
        setUpData()
    }
    
    private func setUpData() {
        productTitle.text = product.title
        productDescription.text = product.description
        productCategory.text = product.category.rawValue
        productPrice.text = "$\(product.price)"
        productImageView.setImage(from: product.image)
    }

}
