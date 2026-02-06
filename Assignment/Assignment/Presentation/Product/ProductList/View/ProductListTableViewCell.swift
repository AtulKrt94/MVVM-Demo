//
//  ProductListTableViewCell.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import UIKit

final class ProductListTableViewCell: UITableViewCell {
    
    @IBOutlet weak var productImageView: AppImageView!
    @IBOutlet weak var productStackView: UIStackView!
    @IBOutlet weak var productTitle: UILabel!
    
    @IBOutlet weak var productDescription: UILabel!
    @IBOutlet weak var productCategory: UILabel!
    @IBOutlet weak var productPrice: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        productImageView.image = nil
        productImageView.cancel()
    }
    
    func populate(with product: Product) {
        productTitle.text = product.title
        productDescription.text = product.description
        productCategory.text = product.category.rawValue
        productPrice.text = "$\(product.price)"
        productImageView.setImage(from: product.image)
    }
    
}

extension ProductListTableViewCell {
    static let reuseIdentiFier = "ProductListTableViewCell"
}
