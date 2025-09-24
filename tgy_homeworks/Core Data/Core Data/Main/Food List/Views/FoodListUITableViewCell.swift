//
//  CookListUITableViewCell.swift
//  Core Data
//
//  Created by Muharrem Köroğlu on 24.09.2025.
//

import UIKit

class FoodListUITableViewCell: UITableViewCell {
    
    static let identifier: String = "FoodListUITableViewCell"
        
    private lazy var foodImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private lazy var foodNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .preferredFont(forTextStyle: .title3)
        return label
    }()
    
    private lazy var foodImageAndNameStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [foodImageView, foodNameLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = 16
        return stackView
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        setUpViews()
        setUpConstraints()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension FoodListUITableViewCell {
    
    func configure(with food: FoodModel) {
        
        foodImageView.image = UIImage(data: food.foodImage)
        foodNameLabel.text = food.foodName
        
    }
    
}



private extension FoodListUITableViewCell {
    
    func setUpViews() {
        
        contentView.addSubview(foodImageAndNameStackView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            foodImageAndNameStackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            foodImageAndNameStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            foodImageAndNameStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            foodImageAndNameStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            
            foodImageView.heightAnchor.constraint(equalToConstant: 70),
            foodImageView.widthAnchor.constraint(equalToConstant: 70)
            
            
        ])
        
    }
    
}
