//
//  MovieCollectionViewCell.swift
//  VIPERMovie
//
//  Created by Muharrem Köroğlu on 3.10.2025.
//

import UIKit
import VIPERMovieAPI
import SDWebImage

class MovieCollectionViewCell: UICollectionViewCell {
    
    static let identifier: String = "MovieCollectionViewCell"
    
    private let movieImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let movieNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.preferredFont(forTextStyle: .headline)
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpCell()
        setUpConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    
}

extension MovieCollectionViewCell {
    
    func configure(with movie: Movie) {
        if let path = movie.posterPath {
            let url = URL(string: "https://image.tmdb.org/t/p/original\(path)")
            movieImageView.sd_setImage(with: url)
        } else {
            movieImageView.image = nil
        }
        movieNameLabel.text = movie.title
        
    }
    
}

private extension MovieCollectionViewCell {
    
    func setUpCell() {
        
        contentView.addSubview(movieImageView)
        contentView.addSubview(movieNameLabel)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            movieImageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            movieImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            movieImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            movieImageView.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 1),
            movieImageView.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.8),
            
            movieNameLabel.topAnchor.constraint(equalTo: movieImageView.bottomAnchor, constant: 8),
            movieNameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            movieNameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            movieNameLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
                        
        ])
    }
    
}
